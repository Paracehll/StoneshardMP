using System;
using System.Globalization;
using StoneForge;
using StoneshardMP.Features.Players;

namespace StoneshardMP.Features.Menu;

// The MP settings page: StoneForge's own controls, shown in the game's Settings menu by its MP tab, top to
// bottom in the menu's right container - no second window. Each option is a ModSetting from MpSettings, and its
// label, tooltip, value, range and the control it belongs to (a checkbox for a toggle, a slider for a range, a
// text box for a name or a typed number, a dropdown for a choice) all come from the setting itself: a row is
// built for it and writes straight back to it, so no value is kept a second time. The page sits where the
// menu's container is, and scrolls itself as the game's pages do, with its own scrollbar.
public sealed class MpTab : UIScrollArea
{
    // The sections shown, top to bottom, by the keys the settings were registered with under ModSettings.
    private static readonly (string Title, string[] Keys)[] Sections =
    {
        ("Multiplayer", new[] { "name", "showNames", "partyFrames" }),
        ("Hosting", new[] { "port", "maxPlayers" }),
        ("Nameplates", new[] { "nameplateEnabled", "nameplateSize", "nameplateColor", "nameplateAlpha" }),
        ("Logs", new[] { "showOtherPlayersLogs" }),
    };

    // The game menu's page column, and where a control starts after its label.
    private const double PageWidth = 310, PageHeight = 247, ControlX = 118, ControlWidth = 155;

    private readonly MpSettings _settings;

    public MpTab(MpSettings settings) : base(0, 0, PageWidth, PageHeight)
    {
        _settings = settings;
        Spacing = 8;
    }

    // Rebuilt each time the tab opens, so the controls show the settings as they are now. While it shows, the
    // game's scrollbar is put away: nothing of the game's is left in its container for it to scroll.
    public void Rebuild()
    {
        Clear();
        foreach (var (title, keys) in Sections)
        {
            AddHeader(Translation.Get(title));
            foreach (string key in keys)
                if (_settings.Get<ModSetting>(key) is { Visible: true } setting)
                    AddSetting(setting);
        }
        GameScrollbar(false);
    }

    // The game's scrollbar comes back for its own tabs (they scroll their pages with it).
    public void RestoreGameScrollbar() => GameScrollbar(true);

    // Sits in the menu's right container, whatever the resolution: the menu keeps the container's place in
    // camera coordinates (its GUI lives in instance variables, not in x and y), and the game draws its GUI one
    // gameframe border and one letterbox in from the window's corner - which is where this screen's (0, 0) is.
    protected override void OnUpdate(double deltaTime)
    {
        base.OnUpdate(deltaTime);
        var menu = Menu();
        if (!menu.Exists)
            return;
        double unit = Draw.Scale;
        X = menu.Get("rightContainerX").AsReal + Game.Global["gameframe_offset_left"].AsReal
            + Game.Global["window_offset_x"].AsReal / unit;
        Y = menu.Get("rightContainerY").AsReal + Game.Global["gameframe_offset_top"].AsReal
            + Game.Global["window_offset_y"].AsReal / unit;
        Width = menu.Get("rightContainerWidth").AsReal;
        Height = menu.Get("rightContainerHeight").AsReal;
    }

    private static Instance Menu()
    {
        int index = Gm.AssetGetIndex("o_settings_menu");
        return index < 0 ? default : Game.CallBuiltin("instance_find", index, 0).AsInstance;
    }

    // Showing and hiding the game's scrollbar its own way (scr_guiVisibleUpdate keeps the GUI's own visibility
    // as well as `visible`, which is what the game writes back): the container is the track and holds the
    // sliding thumb; the arrows are the menu's.
    private static void GameScrollbar(bool show)
    {
        var menu = Menu();
        if (!menu.Exists)
            return;
        Game.CallScript("scr_guiVisibleUpdate", default, menu.Get("scrollbarContainer").AsInstance, show);
        Game.CallScript("scr_guiVisibleUpdate", default, menu.Get("scrollbarUP").AsInstance, show);
        Game.CallScript("scr_guiVisibleUpdate", default, menu.Get("scrollbarDOWN").AsInstance, show);
    }

    // Every kind of setting gets the control its class describes. Adding a setting of another kind means adding
    // one case here; nothing else on the page needs to know its key or its value.
    private void AddSetting(ModSetting setting)
    {
        string label = Label(setting);
        switch (setting)
        {
            case ToggleSetting toggle:
            {
                var box = AddCheckbox(label, toggle.Value, toggle.Tooltip);
                box.Changed += value => toggle.Value = value;
                break;
            }
            case SliderSetting slider:
            {
                var control = Row(label, slider.Tooltip).Add(new UISlider(ControlX, 1, slider.Min, slider.Max,
                    slider.Value, ControlWidth)
                { Step = slider.Step, Format = slider.Format });
                control.Changed += value => slider.Value = value;
                break;
            }
            case TextSetting text:
            {
                var control = Row(label, text.Tooltip).Add(new UITextBox(ControlX, 0, ControlWidth, text.Value)
                { MaxLength = text.MaxLength });
                control.Submitted += value => text.Value = value;
                break;
            }
            case NumberSetting number:
            {
                var control = Row(label, number.Tooltip).Add(new UITextBox(ControlX, 0, ControlWidth, Text(number))
                { MaxLength = 12, Accepts = character => char.IsDigit(character)
                    || (IsColour(number) && "xXabcdefABCDEF#".Contains(character)) });
                control.Submitted += value =>
                {
                    if (TryParse(value, out int parsed))
                        number.Value = parsed;
                    else
                        control.Text = Text(number);
                };
                break;
            }
            case ChoiceSetting choice:
            {
                var control = Row(label, choice.Tooltip).Add(
                    new UIDropdown(choice.Options, ControlX, 0, ControlWidth, choice.Value));
                control.Changed += index => choice.Value = index;
                break;
            }
        }
    }

    // A row holds a label and one control, at the game's label / control split.
    private UIGroup Row(string label, string? tooltip)
    {
        var row = Add(new UIGroup(0, 0, ContentWidth - 5, 18) { Tooltip = tooltip });
        row.Add(new UILabel(label, 0, 2, Draw.Muted));
        return row;
    }

    // The setting's label in the player's language when we have one, else the label it declares.
    private static string Label(ModSetting setting)
    {
        string label = Translation.Get(setting.Key);
        return label == setting.Key ? setting.Label : label;
    }

    // A colour is the one whole number the player enters in hex; the rest are decimal.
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
