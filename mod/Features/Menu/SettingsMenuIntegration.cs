using StoneForge;

namespace StoneshardMP.Features.Menu;

// Adds the mod's "MP" tab to the game's Settings menu (Esc -> Settings), as UI+ adds its "UI+": a tab instance of
// our own object (a child of o_settings_tab) in the menu's tab column. Opening it clears the menu's right-hand
// container (the parent's Other 10) and shows the mod's page there (MpTab): StoneForge controls over the
// container, top to bottom.
// StoneForge adds a mod's objects to the game data at the game's next start, so the tab appears from that start on.
public sealed class SettingsMenuIntegration
{
    private const int TabSlot = 6;      // after the game's own tabs and the ones built into the menu (MSL's, UI+'s)
    private const int TabStepY = 26;

    private readonly ModContext _context;
    private readonly MpSettingsTab _tab;
    private bool _warned;

    public SettingsMenuIntegration(ModContext context, MpSettings settings)
    {
        _context = context;
        _tab = new MpSettingsTab();
        context.Objects.Add(_tab);

        // The page lives on a screen of its own, shown while the menu is open on the MP tab; rebuilt each time
        // it appears, so the controls show the settings as they are now. The game's scrollbar comes back when
        // the page goes, for the tabs that scroll with it.
        var page = new MpTab(settings);
        var screen = context.UI.When(TabOpen);
        screen.Add(page);
        screen.Shown += page.Rebuild;
        screen.Hidden += page.RestoreGameScrollbar;

        context.OnCode("gml_Object_o_settings_menu_Create_0", after: (menu, _) => AddTab(menu));
    }

    // Whether the Settings menu is open on the MP tab: the menu remembers the open tab by object.
    private bool TabOpen()
    {
        int index = _tab.Index;
        if (index < 0)
            return false;
        int menu = Gm.AssetGetIndex("o_settings_menu");
        if (menu < 0 || !Game.CallBuiltin("instance_exists", menu).AsBool)
            return false;
        return Game.Global["settingsMenuTab"].AsInt == index;
    }

    // The settings menu's Create makes its own tabs; ours comes after them, in the next place down the column.
    private void AddTab(Instance menu)
    {
        if (menu.IsNone || !menu.Exists)
            return;

        int index = _tab.Index;
        if (index < 0)
        {
            if (!_warned)
            {
                _warned = true;
                _context.Log("MP settings tab: the game needs one more start to install the mod's objects.");
            }
            return;
        }

        int depth = menu.Get("depth").AsInt - 11;
        double x = menu.Get("adaptiveOffsetX").AsReal + 50;
        double y = menu.Get("adaptiveOffsetY").AsReal + 13 + TabStepY * TabSlot;
        var tab = Game.CallScript("scr_guiCreateInteractive", default, menu, index, depth, x, y).AsInstance;
        if (tab.IsNone || !tab.Exists)
            return;

        // The menu remembers the open tab by object; if it's ours, show its page as the game does for its own.
        if (Game.Global["settingsMenuTab"].AsInt == index)
            Game.CallBuiltinAs("event_user", tab, default, 0);
    }
}
