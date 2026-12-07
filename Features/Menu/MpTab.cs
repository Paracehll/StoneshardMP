using System;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Menu;

// The "MP" tab of the game's Settings menu (built by UI+ style): a child of o_settings_tab.
// Its page is built in the menu's right-hand container when opened, using the game's own GUI pieces
// (scr_guiCreateCheckbox, scr_guiCreateInteractive, etc.). The C# code syncs values and handles events,
// while the visual styling matches UI+ and the game's own tabs.
//
// Controls are driven by MpSettings' ModSetting objects: Build() lists each row explicitly and passes the
// matching setting object (ToggleSetting / SliderSetting / TextSetting / NumberSetting), so the control's
// value, min, max, step and format all come from ModSetting - no per-key switch, no hardcoded values
// duplicated from MpSettings. UI writes back generically by mp_key through MpSettings.Get<T>(key).
public sealed class MpTab : GameObject
{
    private readonly MpSettings _settings;
    private Instance _focusedTextbox;
    private string _lastKeyboardTyped = "";

    public MpTab(MpSettings settings) : base("mp_tab", "o_settings_tab") => _settings = settings;

    protected override void OnCreate(Instance self)
    {
        self.Set("text", "MP");
    }

    protected override void OnUserEvent(Instance self, int userEvent)
    {
        if (userEvent == 0)
            Build(self);
    }

    // Handle textbox focus from clicks
    protected override void OnLeftPressed(Instance self)
    {
        if (_focusedTextbox.Exists)
            return; // already focused

        // Find which textbox was clicked by checking mouse position
        if (Game.CallBuiltin("position_meeting", Game.Global["guiMouseX"], Game.Global["guiMouseY"], default).AsBool)
        {
            // Textbox click handled in Step via gui mouse checks
        }
    }

    // Handle keyboard input for textbox editing
    protected override void OnStep(Instance self)
    {
        if (!_focusedTextbox.Exists)
            return;

        // Handle textbox focus using global.guiMouseX/Y and can_press_gui
        bool canPress = Game.CallScript("can_press_gui", default).AsBool;
        if (canPress && Game.CallBuiltin("position_meeting", Game.Global["guiMouseX"], Game.Global["guiMouseY"], _focusedTextbox).AsBool)
        {
            // Still over the textbox, handle typing
            HandleTextboxTyping();
        }
        else
        {
            // Clicked elsewhere or released - commit or cancel
            CommitTextbox(_focusedTextbox);
        }
    }

    private void HandleTextboxTyping()
    {
        string typed = Keyboard.Typed ?? "";
        string current = _focusedTextbox.Get("mp_text").AsString;
        int max = current.Length;

        if (typed.Length > _lastKeyboardTyped.Length && typed.StartsWith(_lastKeyboardTyped))
        {
            // New characters
            string added = typed[_lastKeyboardTyped.Length..];
            for (int i = 0; i < Math.Min(added.Length, 32 - current.Length); i++)
            {
                current += added[i];
            }
            _focusedTextbox.Set("mp_text", current);
        }
        else if (string.IsNullOrEmpty(typed) || typed.Length < _lastKeyboardTyped.Length)
        {
            // Backspace or cleared
            int newLen = typed.Length;
            if (newLen < max)
                current = current[..newLen];
            _focusedTextbox.Set("mp_text", current);
        }
        _lastKeyboardTyped = typed;

        // Enter/Escape handling would be done via Keyboard.Pressed checks
    }

    private void CommitTextbox(Instance textbox)
    {
        string text = textbox.Get("mp_text").AsString;
        string key = textbox.Get("mp_key").AsString;

        // Write back generically by key: a text box edits whichever setting its key names.
        var textSetting = _settings.Get<TextSetting>(key);
        if (textSetting != null)
        {
            textSetting.Value = text;
            _focusedTextbox = default;
            return;
        }

        var numberSetting = _settings.Get<NumberSetting>(key);
        if (numberSetting != null)
        {
            if (TryParseHexColour(text, out int colour))
            {
                numberSetting.Value = colour;
            }
            else
            {
                textbox.Set("mp_text", $"0x{numberSetting.Value:X6}");
            }
            _focusedTextbox = default;
            return;
        }

        _focusedTextbox = default;
    }

    private static bool TryParseHexColour(string text, out int colour)
    {
        colour = 0;
        text = text.Trim().TrimStart('#', '0', 'x', 'X');
        return int.TryParse(text, System.Globalization.NumberStyles.HexNumber, null, out colour) && colour >= 0;
    }

    private void Build(Instance self)
    {
        var menu = self.Get("guiParent").AsInstance;
        if (menu.IsNone || !menu.Exists)
            return;
        var page = menu.Get("rightContainer").AsInstance;
        if (page.IsNone || !page.Exists)
            return;

        int depth = menu.Get("depth").AsInt;
        double width = menu.Get("rightContainerWidth").AsReal;

        Game.CallScript("scr_guiContainerSpaceUpdate", default, page, 10, 10, 10, 10);
        Game.CallScript("scr_guiContainerChildrenSpaceUpdate", default, page, 0, 5);

        // Header + Multiplayer section
        Header(page, depth, width, Translation.Get("Multiplayer"));
        AddCheckbox(page, depth, _settings.ShowNames, "showNames");
        AddCheckbox(page, depth, _settings.PartyFrames, "partyFrames");
        AddTextBox(page, depth, width, _settings.Name, "name");

        // Header + Hosting section
        Header(page, depth, width, Translation.Get("Hosting"));
        AddSlider(page, depth, width, _settings.MaxPlayers, "maxPlayers");

        // Header + Nameplates section
        Header(page, depth, width, Translation.Get("Nameplates"));
        AddCheckbox(page, depth, _settings.NameplateEnabled, "nameplateEnabled");
        AddSlider(page, depth, width, _settings.NameplateSize, "nameplateSize");
        AddTextBox(page, depth, width, _settings.NameplateColor, "nameplateColor");
        AddSlider(page, depth, width, _settings.NameplateAlpha, "nameplateAlpha");

        // Header + Logs section
        Header(page, depth, width, Translation.Get("Logs"));
        AddCheckbox(page, depth, _settings.ShowOtherPlayersLogs, "showOtherPlayersLogs");

        // Empty spacer at the end
        Spacing(page, depth, 10);
    }

    // Header: a section title over the hover line (as the game's own Settings pages).
    private static void Header(Instance page, int depth, double width, string text)
    {
        var header = Game.CallScript("scr_guiCreateSimple", default, page, 1397, depth - 1).AsInstance;
        if (header.IsNone || !header.Exists)
            return;
        header.Set("text", text);
        header.Set("image_xscale", width - 10);
        header.Set("image_yscale", 16);
        Game.CallScript("scr_guiSizeUpdate", default, header, width - 10, 16);
    }

    // Checkbox: use the game's o_checkbox. The parent GML's Other 24 sizes it; its click triggers user event 0.
    // Value comes from the ToggleSetting object; no key or value is hardcoded here.
    private Instance AddCheckbox(Instance page, int depth, ToggleSetting setting, string key)
    {
        int checkboxObj = 6799; // o_checkbox
        var box = Game.CallScript("scr_guiCreateCheckbox", default, page, checkboxObj, depth - 1, 0, 0).AsInstance;
        if (box.IsNone || !box.Exists)
            return box;
        box.Set("text", Translation.Get(key));
        box.Set("selected", setting.Value);
        Game.CallBuiltinAs("event_user", box, default, 14); // size the box to text
        box.Set("mp_key", key);
        return box;
    }

    // Slider: use the game's o_slider with s_music_slide sprite, parent to o_music_bar.
    // Min / Max / Step / Format / Value all come from the SliderSetting object.
    private Instance AddSlider(Instance page, int depth, double width, SliderSetting setting, string key)
    {
        int sliderObj = 8234; // o_slider
        var row = Game.CallScript("scr_guiCreateContainer", default, page, 85, depth).AsInstance;
        if (row.IsNone || !row.Exists)
            return row;
        Game.CallScript("scr_guiSizeUpdate", default, row, width, 14);
        Game.CallScript("scr_guiCreateText", default, row, depth - 1, 0, 2, Translation.Get(key),
            Game.CallBuiltin("make_colour_rgb", 149, 121, 106));

        var bar = Game.CallScript("scr_guiCreateContainer", default, row, 6778, depth - 1, 118, 2).AsInstance;
        if (bar.IsNone || !bar.Exists)
            return bar;

        // Slider track + draggable knob (o_slider handles the drag, user event 1 fires on change)
        var slider = Game.CallScript("scr_guiCreateInteractive", default, bar, sliderObj, depth - 1, 118, 14).AsInstance;
        if (slider.IsNone || !slider.Exists)
            return slider;

        double span = setting.Max - setting.Min;
        slider.Set("valueMin", setting.Min);
        slider.Set("valueMax", setting.Max);
        slider.Set("fixed", true);
        slider.Set("fixedSteps", Math.Max(1, (int)Math.Round(span / setting.Step)));
        slider.Set("positionPercent", span > 0 ? Math.Clamp((setting.Value - setting.Min) / span, 0, 1) : 0);
        slider.Set("mp_key", key);

        // Apply slider display directly (same as o_slider.Other_11)
        ApplySlider(slider, bar, setting.Value, setting.Max,
            setting.Format?.Invoke(setting.Value) ?? $"{setting.Value:G}");

        return slider;
    }

    // Apply slider value: position the knob and set bar text (mirrors o_UIP_slider.Other_11 behavior)
    private static void ApplySlider(Instance slider, Instance bar, double current, double max, string display)
    {
        double percent = slider.Get("positionPercent").AsReal;
        double min = slider.Get("valueMin").AsReal;

        bool fixedSnap = slider.Get("fixed").AsBool;
        int steps = slider.Get("fixedSteps").AsInt;
        if (fixedSnap)
        {
            double stepSize = steps > 0 ? 1.0 / steps : 0.5;
            percent = Math.Round(percent / stepSize) * stepSize;
        }

        // Convert to display value (0-1 range)
        double value = Game.CallScript("scr_convertToNewRange", default, percent, min, max, 0, 1).AsReal;
        double position = Game.CallScript("scr_convertToNewRange", default, percent, -4, 146, 0, 1).AsReal;

        slider.Set("positionPercent", percent);
        slider.Set("value", value);

        // Update the bar display (like o_music_bar_Draw)
        bar.Set("valueLeftDraw", true);
        bar.Set("valueLeft", display);
        bar.Set("valueRightDraw", true);
        bar.Set("valueRight", $"{max:0}");

        // Position the knob
        Game.CallScript("scr_guiPositionOffsetUpdate", slider, position, slider.Get("guiPositionOffsetTop").AsReal);
    }

    // TextBox: label + editable text field.
    // o_ui_input (6857) isn't interactive, so scr_guiCreateInteractive rejects it.
    // Instead we show the value with scr_guiCreateText and use o_checkbox (6799, which IS interactive)
    // as the clickable focus area over the text.
    private Instance AddTextBox(Instance page, int depth, double width, TextSetting setting, string key)
    {
        return AddTextBox(page, depth, width, setting.Value, key);
    }

    // TextBox: label + editable text field (for NumberSetting, rendered as its text).
    private Instance AddTextBox(Instance page, int depth, double width, NumberSetting setting, string key)
    {
        return AddTextBox(page, depth, width, setting.Value.ToString(), key);
    }

    // TextBox core: label + editable text field.
    private Instance AddTextBox(Instance page, int depth, double width, string current, string key)
    {
        var row = Game.CallScript("scr_guiCreateContainer", default, page, 85, depth).AsInstance;
        if (row.IsNone || !row.Exists)
            return row;
        Game.CallScript("scr_guiSizeUpdate", default, row, width, 20);

        Game.CallScript("scr_guiCreateText", default, row, depth - 1, 0, 2, Translation.Get(key),
            Game.CallBuiltin("make_colour_rgb", 149, 121, 106));

        // Text value display
        var textValue = Game.CallScript("scr_guiCreateText", default, row, depth - 1, 118, 1, current,
            Game.CallBuiltin("make_colour_rgb", 255, 255, 255)).AsInstance;
        if (textValue.IsNone || !textValue.Exists)
            return textValue;

        // Interactive focus area (o_checkbox IS interactive; o_ui_input is not)
        var textbox = Game.CallScript("scr_guiCreateInteractive", default, row, 6799, depth - 1, 118, 1).AsInstance;
        if (textbox.IsNone || !textbox.Exists)
            return textbox;

        textbox.Set("mp_key", key);
        textbox.Set("mp_text", current);
        textbox.Set("text", current);

        return textbox;
    }

    // Empty spacer row at the end of the page.
    private static void Spacing(Instance page, int depth, double height)
    {
        var row = Game.CallScript("scr_guiCreateContainer", default, page, 85, depth).AsInstance;
        if (row.IsNone || !row.Exists)
            return;
        double width = page.Get("guiWidth").AsReal;
        Game.CallScript("scr_guiSizeUpdate", default, row, width > 0 ? width : 300, height);
    }
}
