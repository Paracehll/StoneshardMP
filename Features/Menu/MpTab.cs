using System;
using System.Collections.Generic;
using System.Globalization;
using StoneForge;

namespace StoneshardMP.Features.Menu;

// The MP settings page: StoneForge's own controls, shown in the game's Settings menu by its MP tab, top to
// bottom in the menu's right container - no second window. Each option is a ModSetting from MpSettings, and its
// label, tooltip, value, range and the control it belongs to (a checkbox for a toggle, a slider for a range, a
// text box for a name or a typed number, a dropdown for a choice) all come from the setting itself: a row is
// built for it and writes straight back to it, so no value is kept a second time.
//
// The page sits over the menu's container and scrolls itself, with its scrollbar on the strip where the menu
// draws its own (the menu paints that track from its Draw event, whatever is in the container), so the page
// looks as the game's pages do and the menu's scrollbar logic is left alone.
public sealed class MpTab : UIScrollArea
{
    // The sections shown, top to bottom, by the keys the settings were registered with under ModSettings. Three
    // shapes a page may use: ("Title", new[] { keys }) - a header over its keys' rows; ("Title") - a header
    // alone, no rows under it (a tip); ("") - a blank line, nothing added but the space.
    private static readonly Section[] Sections =
    {
        ("menu.tip.reset"),

        ("Server", new[] {
            // permission
            "containerMutex",
            "hostOnlySleep",
            // combat
            "dotForcesTurns",
            "teamkill",
            "sharedIntel",
            // world
            "npcSimulation",
            "poiUpdateTime",
            // turn
            "turnTimeout",
            "itemRetention",
            "turnMultiplier",
            "dayLength",
            "statusLength",
        }), (""),

        ("TurnOrder", new[] {
            "turnUiOffsetX",
            "turnUiOffsetY",
            "turnUiScale",
            "turnDirection",
        }), (""),

        ("Party", new[] {
            // "showNames",
            "partyFrames",
            "showPlayerStatusEffects",
            "showPlayerSkillCooldowns",
            "showClock",
            "partyOffsetX",
            "partyOffsetY",
            "partyScale",
        }), (""),

        ("Nameplates", new[] {
            "name",
            "nameplateEnabled",
            "nameplateSize",
            "nameplateOffsetX",
            "nameplateOffsetY",
            "nameplateColor",
            "nameplateAlpha",
            "mapPlayerMarkerColor",
        }), (""),

        // (The rules of playing together - who may harm whom, whether shots take us in flight, whether one
        // player at a time has a container open: the host's to set, as their tooltips say. The colour an
        // attack on a player wears is each screen's own.)
        ("Player", new[] {
            "hoverPlayerColor",
            "attackPlayerColor",
            "showPlayerSkills",
            "leifTraining",
            "showOtherPlayersLogs",
            // (A local performance option rather than a rule of play: where the ground loot's packets are
            // built - off the game's thread, or right on it.)
            "itemWorker",
        }), (""),
        
        // ("Logs", new[] { 
        // }), (""),

        ("Hosting", new[] {
            "port",
            "maxPlayers",
        }), (""),

        // ("Debug", new[] {
        // }), (""),
    };

    // One entry of Sections: a header over the rows of its keys. The conversions let the array be written in
    // the three shapes its comment lists - a (Title, Keys) pair for a section, the bare title for a header
    // alone, the empty string for a blank line (a header of no keys, which Rebuild draws as a spacer).
    private readonly record struct Section(string Title, string[] Keys)
    {
        public static implicit operator Section((string Title, string[] Keys) section) => new(section.Title, section.Keys);
        public static implicit operator Section(string title) => new(title, Array.Empty<string>());
    }

    // The game menu's page column (310) with the scrollbar strip the menu draws beside it, and where a control
    // starts after its label.
    private const double PageWidth = 325, PageHeight = 247, ControlX = 118, ControlWidth = 155, RowHeight = 18,
        SwatchWidth = 16, SwatchMargin = 8;

    private readonly MpSettings _settings;
    // The rows shown, by the setting each is for: a middle-click on one puts that setting back as it shipped.
    private readonly List<(UIElement Row, ModSetting Setting)> _rows = new();
    private readonly ModLocalization _texts;

    public MpTab(MpSettings settings, ModLocalization texts) : base(0, 0, PageWidth, PageHeight)
    {
        _settings = settings;
        _texts = texts;
        Spacing = 4;
    }

    // Rebuilt each time the tab opens, so the controls show the settings as they are now, in the language the
    // game is on (labels and tooltips by the setting's key, straight from the Localization folder).
    public void Rebuild() => Rebuild(keepScroll: false);

    private void Rebuild(bool keepScroll)
    {
        // (The area's Clear puts it back at its top - kept here when a one-setting reset rebuilds the page:
        // the whole page jumping up under the row just clicked is no way to show what changed.)
        double scroll = ScrollOffset;
        Clear();
        _rows.Clear();
        foreach (var (title, keys) in Sections)
        {
            if (title.Length == 0)
                AddSpacer();
            else
                AddHeader(_texts.Get(title));
            foreach (string key in keys)
                if (_settings.Get<object>(key) is { } setting && Shown(setting))
                    AddSetting(setting);
        }
        if (keepScroll)
            ScrollTo(scroll);
    }

    // A blank line between sections: a group draws nothing, so this is just a stretch of air, one spacing tall
    // on top of the spacing the layout puts either side of it.
    private void AddSpacer() => Add(new UIGroup(0, 0, 0, Spacing));

    // Sits in the menu's right container, whatever the resolution. The container's place is read the game's own
    // way (scr_guiScreenInstanceX/Y: an instance's x is its whole layout through the menu, and the menu is
    // laid out centred - the container's rightContainerX on its own is only its place inside the menu). That is
    // a camera position; the game draws its GUI one gameframe border and one letterbox in from the window's
    // corner, which is where this screen's (0, 0) is - the same terms the game's own guiMouse adds.
    protected override void OnUpdate(double deltaTime)
    {
        base.OnUpdate(deltaTime);
        var page = Container();
        if (!page.Exists)
            return;
        double unit = Draw.Scale;
        X = Game.CallScript("scr_guiScreenInstanceX", default, page).AsReal
            + Game.Global["gameframe_offset_left"].AsReal + Game.Global["window_offset_x"].AsReal / unit;
        Y = Game.CallScript("scr_guiScreenInstanceY", default, page).AsReal
            + Game.Global["gameframe_offset_top"].AsReal + Game.Global["window_offset_y"].AsReal / unit;
        // (Middle-click a row: that setting is as it shipped - the control rebuilt showing it. The game's own
        // Defaults button asks first and does them all; this is the one-setting, no-questions way.)
        if (!Mouse.Pressed(Mouse.Middle))
            return;
        double mx = Mouse.X, my = Mouse.Y;
        foreach (var (row, setting) in _rows)
        {
            if (mx < row.ScreenX || mx >= row.ScreenX + row.Width || my < row.ScreenY || my >= row.ScreenY + row.Height)
                continue;
            setting.Reset();
            Rebuild(keepScroll: true);
            break;
        }
    }

    // The menu's page container.
    private static Instance Container()
    {
        int index = Gm.AssetGetIndex("o_settings_menu");
        if (index < 0)
            return default;
        var menu = Game.CallBuiltin("instance_find", index, 0).AsInstance;
        return menu.Exists ? menu.Get("rightContainer").AsInstance : default;
    }

    // Only what's visible gets a row (the rest is just saved - JoinAddress, PartyHidden); a colour setting is
    // shown by its wrapped NumberSetting's own.
    private static bool Shown(object setting) => setting switch
    {
        ColorSetting colour => colour.Visible,
        ModSetting saved => saved.Visible,
        _ => false
    };

    // Every kind of setting gets the control its class describes. Adding a setting of another kind means adding
    // one case here; nothing else on the page needs to know its key or its value.
    private void AddSetting(object setting)
    {
        ModSetting? of = setting switch { ColorSetting colour => colour.Setting, ModSetting saved => saved, _ => null };
        string key = of?.Key ?? "";
        string label = _texts.Get(key);
        // A server setting's short mark before its label, as the long one is before its tooltip (SettingTooltip):
        // "[S] Teamkill" - the row says at a glance whose word the setting is.
        if (of is { } mod && _settings.IsServer(mod))
            label = $"{_texts.Get("serverSide.short")} {label}";
        string? tooltip = setting switch { ColorSetting colour => SettingTooltip(colour.Setting), ModSetting saved => SettingTooltip(saved), _ => null };
        UIElement? row = null;

        switch (setting)
        {
            case ColorSetting colour:
            {
                // Three sliders share the row with the name: the colour's hue, its saturation and its brightness -
                // no numbers shown, their places saying which is which. The rectangle at the row's right, a margin in
                // from its edge (which the scroll area cuts at), is the colour they make, live.
                double swatchX = ContentWidth - 5 - SwatchMargin - SwatchWidth;
                double sliders = swatchX - 6 - ControlX;
                double width = Math.Floor((sliders - 12) / 3);
                row = Row(label, tooltip);
                var hue = row.Add(new UISlider(ControlX, 1, 0, 360, colour.Hue, width) { ShowValue = false });
                hue.Changed += value => colour.Value = ColorSetting.WithHue(colour.Value, value);
                var saturation = row.Add(new UISlider(ControlX + width + 6, 1, 0, 1, colour.Saturation, width)
                { ShowValue = false });
                saturation.Changed += value => colour.Value = colour.AtSaturation(value);
                var brightness = row.Add(new UISlider(ControlX + (width + 6) * 2, 1, 0, 1, colour.Brightness, width)
                { ShowValue = false });
                brightness.Changed += value => colour.Value = colour.AtBrightness(value);
                // The preview, a line of the page's text tall, mid the row high - drawn from the value as it
                // changes, so it moves with the sliders.
                UIElement preview = row.Add(colour.Preview());
                preview.Width = SwatchWidth;
                preview.Height = Draw.TextHeight("0", 100);
                preview.X = swatchX;
                preview.Y = (RowHeight - preview.Height) / 2;
                break;
            }
            case ToggleSetting toggle:
            {
                var group = Add(new UIGroup(0, 0, ContentWidth - 5, RowHeight) { Tooltip = tooltip, HitTest = true });
                var box = group.Add(new UICheckbox(label, 5, 0, toggle.Value));
                box.Changed += value => toggle.Value = value;
                row = group;
                break;
            }
            case SliderSetting slider:
            {
                var control = Row(label, tooltip).Add(new UISlider(ControlX, 1, slider.Min, slider.Max,
                    slider.Value, ControlWidth)
                { Step = slider.Step, Format = slider.Format });
                control.Changed += value => slider.Value = value;
                // (The day's length under an automatic multiplier is the rule's to write - a drag here would be
                // taken back off the knob the moment it moved - so it stands down till Manual. The statuses'
                // length the rule never writes: its slider stays live.)
                if (_settings.AutomaticLengths && key == "dayLength")
                    control.Enabled = false;
                row = control.Parent;
                break;
            }
            case TextSetting text:
            {
                var control = Row(label, tooltip).Add(new UITextBox(ControlX, 0, ControlWidth, text.Value)
                { MaxLength = text.MaxLength });
                // (Applied as it's typed, as the sliders' and toggles' changes are - only on Enter before
                // this, and the menu can take that press before this page's frame sees it: the value never
                // landed, and reopening the page showed the setting as it was.)
                control.TextChanged += value => text.Value = value;
                control.Submitted += value => text.Value = value;
                row = control.Parent;
                break;
            }
            case NumberSetting number:
            {
                // (A minus sign where the setting's range has one: "Player item retention" goes down to -1,
                // its never-cleared.)
                var control = Row(label, tooltip).Add(new UITextBox(ControlX, 0, ControlWidth,
                    number.Value.ToString(CultureInfo.InvariantCulture))
                { MaxLength = 12, Accepts = number.Min < 0 ? (Func<char, bool>)(c => char.IsDigit(c) || c == '-') : char.IsDigit });
                // (Applied as it's typed, for the same reason as the text settings above: a number that reads
                // as it stands is the value (the setting clamps it to its range); what doesn't yet - empty, a
                // lone minus - leaves it till it does. Enter then just puts the clamped value in the box.)
                control.TextChanged += value =>
                {
                    if (int.TryParse(value, NumberStyles.Integer, CultureInfo.InvariantCulture, out int parsed))
                        number.Value = parsed;
                };
                control.Submitted += value =>
                {
                    if (int.TryParse(value, NumberStyles.Integer, CultureInfo.InvariantCulture, out int parsed))
                        number.Value = parsed;
                    control.Text = number.Value.ToString(CultureInfo.InvariantCulture);
                };
                row = control.Parent;
                break;
            }
            case ChoiceSetting choice:
            {
                var control = Row(label, tooltip).Add(
                    new UIDropdown(choice.Options, ControlX, 0, ControlWidth, choice.Value));
                control.Changed += index =>
                {
                    choice.Value = index;
                    // (The multiplier's choice re-lays the page as it's picked - the two lengths' sliders stand
                    // up or down with it, not at the next time the tab is opened. Only here: in the case body
                    // it would rebuild the page from its own rebuilding, and the stack would give out.)
                    if (key == "turnMultiplier")
                        Rebuild(keepScroll: true);
                };
                row = control.Parent;
                break;
            }
        }
        if (row != null && of is { } known)
            _rows.Add((row, known));
    }

    // A setting's tooltip by its key - with the server mark before it when the setting is the server's (the
    // host's) to set (MpSettings.IsServer): the mark is Localization's "serverSide", read in the language the
    // page is on, so one translation of it serves every server setting and none of their texts carries it.
    // The whole of it is wrapped here, before it's set: the game breaks a drawn line on spaces only, so a
    // tooltip in Chinese (no spaces) drew as one long line off its frame - TextWrap breaks where the writing
    // does.
    private string? SettingTooltip(ModSetting setting)
    {
        string tooltip = _texts.Get(setting.Key + ".tooltip");
        if (_settings.IsServer(setting))
            tooltip = $"{_texts.Get("serverSide")} {tooltip}";
        return TextWrap.Wrap(tooltip, TextWrap.TooltipWidth);
    }

    // A row holds a label and one control, at the game's label / control split. The row takes the mouse (a
    // group doesn't by default, a label never): its tooltip lives on it, so hovering the title - or the air
    // either side of the control - says what the setting is, as hovering the control does.
    private UIGroup Row(string label, string? tooltip)
    {
        var row = Add(new UIGroup(0, 0, ContentWidth - 5, RowHeight) { Tooltip = tooltip, HitTest = true });
        row.Add(new UILabel(label, 0, 2, Draw.Muted));
        return row;
    }

    // A colour is the one whole number the player enters in hex (the nameplates' colour, when that feature is
    // here); the rest are decimal.
    private static bool IsColour(NumberSetting setting) => setting.Key == "nameplateColor";

    private static string Text(NumberSetting setting)
        => IsColour(setting) ? $"0x{setting.Value:X6}" : setting.Value.ToString(CultureInfo.InvariantCulture);

    private static bool TryParse(string text, out int value)
    {
        text = text.Trim();
        if (text.StartsWith("0x", StringComparison.OrdinalIgnoreCase)
            && int.TryParse(text.AsSpan(2), NumberStyles.HexNumber, CultureInfo.InvariantCulture, out value))
            return true;
        return int.TryParse(text, NumberStyles.Integer, CultureInfo.InvariantCulture, out value);
    }
}
