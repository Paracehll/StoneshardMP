using System;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Menu;

// The "MP" tab of the game's Settings menu: a child of o_settings_tab (so the game draws and clicks it as a tab).
// Its page is built in the menu's right-hand container when the tab opens (Other 10), with the game's own GUI
// pieces, as UI+ builds its page. (The same settings are on the mod's page in the Mods window too.)
public sealed class MpTab : GameObject
{
    private readonly MpSettings _settings;
    private readonly MpCheckbox _checkbox;
    private readonly MpSlider _slider;

    public MpTab(MpSettings settings, MpCheckbox checkbox, MpSlider slider) : base("mp_tab", "o_settings_tab")
    {
        _settings = settings;
        _checkbox = checkbox;
        _slider = slider;
    }

    protected override void OnCreate(Instance self) => self.Set("text", "MP");

    protected override void OnUserEvent(Instance self, int userEvent)
    {
        if (userEvent == 0)
            Build(self);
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

        Header(page, depth, width, Translation.Get("Multiplayer"));
        Checkbox(page, depth, _settings.ShowNames);
        Checkbox(page, depth, _settings.PartyFrames);

        Header(page, depth, width, Translation.Get("Hosting"));
        Slider(page, depth, width, _settings.MaxPlayers, 2, Session.MaxPlayers, 1);

        Header(page, depth, width, Translation.Get("Nameplates"));
        Checkbox(page, depth, _settings.NameplateEnabled);
        Slider(page, depth, width, _settings.NameplateSize, 0.5, 2.0, 0.1);
        Slider(page, depth, width, _settings.NameplateAlpha, 0.0, 1.0, 0.1);

        Header(page, depth, width, Translation.Get("Logs"));
        Checkbox(page, depth, _settings.ShowOtherPlayersLogs);
    }

    // A section header, as the game's own Settings pages have: its title over the hover line.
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

    // A labelled checkbox of the game's (our own object handles the click: MpCheckbox); Other 24 sizes it to its text.
    private void Checkbox(Instance page, int depth, ToggleSetting setting)
    {
        if (_checkbox.Index < 0)
            return;
        var box = Game.CallScript("scr_guiCreateCheckbox", default, page, _checkbox.Index, depth - 1, 0, 0).AsInstance;
        if (box.IsNone || !box.Exists)
            return;
        box.Set("mp_key", setting.Key);
        box.Set("text", Translation.Get(setting.Key));
        box.Set("selected", setting.Value);
        Game.CallBuiltinAs("event_user", box, default, 14);
    }

    // A row with a label and a slider of the game's (our own object handles the drag: MpSlider), as the audio tab's.
    private void Slider(Instance page, int depth, double width, SliderSetting setting, double min, double max, double step)
    {
        if (_slider.Index < 0)
            return;
        var row = Game.CallScript("scr_guiCreateContainer", default, page, 85, depth).AsInstance;
        if (row.IsNone || !row.Exists)
            return;
        Game.CallScript("scr_guiSizeUpdate", default, row, width, 14);
        Game.CallScript("scr_guiCreateText", default, row, depth - 1, 0, 2, Translation.Get(setting.Key),
            Game.CallBuiltin("make_colour_rgb", 149, 121, 106));

        var bar = Game.CallScript("scr_guiCreateContainer", default, row, 6778, depth - 1, 118, 2).AsInstance;
        if (bar.IsNone || !bar.Exists)
            return;
        var slider = Game.CallScript("scr_guiCreateInteractive", default, bar, _slider.Index, depth - 1).AsInstance;
        if (slider.IsNone || !slider.Exists)
            return;

        // Snapped to the setting's step; the parent's Other 11 turns positionPercent into the value.
        slider.Set("mp_key", setting.Key);
        slider.Set("valueMin", min);
        slider.Set("valueMax", max);
        slider.Set("fixed", true);
        slider.Set("fixedSteps", Math.Max(1, (int)Math.Round((max - min) / step)));
        slider.Set("positionPercent", Math.Clamp((setting.Value - min) / (max - min), 0, 1));
        Game.CallBuiltinAs("event_user", slider, default, 1);
    }
}
