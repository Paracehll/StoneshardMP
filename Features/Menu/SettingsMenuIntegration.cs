using StoneForge;

namespace StoneshardMP.Features.Menu;

// Adds the mod's "MP" tab to the game's Settings menu (Esc -> Settings), as UI+ adds its "UI+": a tab instance of
// our own object (a child of o_settings_tab) in the menu's tab column. Opening it clears the menu's right-hand
// container (the parent's Other 10) and shows the mod's page there (MpTab): StoneForge controls over the
// container, top to bottom.
// StoneForge adds a mod's objects to the game data at the game's next start, so the tab appears from that start on.
public sealed class SettingsMenuIntegration
{
    private const int TabStepY = 26;    // the game's tab step, from its own Create
    // Where the blocker is put, far off any room: nothing else's o_gui_no_click is there, so the one
    // made here can be told from any other before it's destroyed (below).
    private const double Offscreen = -10000;

    private readonly ModContext _context;
    private readonly MpSettingsTab _tab;
    private bool _warned;
    private Instance? _noClick;
    private bool _ours;

    public SettingsMenuIntegration(ModContext context, MpSettings settings)
    {
        _context = context;
        _tab = new MpSettingsTab(context.Localization);
        context.Objects.Add(_tab);

        // The page lives on a screen of its own, shown while the menu is open on the MP tab; rebuilt each time
        // it appears, so the controls show the settings as they are now.
        var page = new MpTab(settings, context.Localization);
        var screen = context.UI.When(TabOpen);
        screen.Add(page);
        screen.Shown += page.Rebuild;

        context.OnCode("gml_Object_o_settings_menu_Create_0", after: (menu, _) => AddTab(menu));

        // While the Settings menu is up, the game's own input stands down (o_gui_no_click, as its dialogue and
        // overlays make): the vanilla page's controls are the game's own GUI, but the mod's page isn't, and the
        // world behind read clicks and keys meanwhile - a slider drag swung the sword.
        context.DrawGui += () =>
        {
            bool open = MenuOpen();
            bool blocked = Game.CallBuiltin("instance_exists", (int)GameObjectId.o_gui_no_click).AsBool;
            if (open && !blocked)
            {
                int index = Gm.AssetGetIndex("o_gui_no_click");
                if (index >= 0)
                {
                    _noClick = Gm.Create<GameInstance>(Offscreen, Offscreen, 0, (GameObjectId)index).Instance.Persist();
                    _ours = true;
                }
            }
            else if (!open && _ours)
            {
                // (Ours and only ours: the game's own code destroys every o_gui_no_click by name - the
                // context button's Talk, Rest, Toggle_Visor and Attack_Mode each run it - so the one made
                // here can be gone by the time the menu closes, and its id taken by a new instance; a
                // stale handle would destroy that one instead. Ours keeps its off-screen place, and
                // nothing else's o_gui_no_click is put there.)
                if (_noClick is { } made && made.Exists
                    && made.Get("x").AsReal == Offscreen && made.Get("y").AsReal == Offscreen)
                    made.Destroy();
                _ours = false;
            }
        };
    }

    // The game's Settings menu, any tab of it (the blocker covers the vanilla tabs' pages and the Defaults
    // question too).
    private bool MenuOpen()
    {
        int menu = Gm.AssetGetIndex("o_settings_menu");
        return menu >= 0 && Game.CallBuiltin("instance_exists", menu).AsBool;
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
        if (Game.Global["settingsMenuTab"].AsInt != index)
            return false;
        // The Defaults button asks before it restores (the menu's confirm container, drawn over everything):
        // while it's up the page stands down, or it would draw over the question.
        int confirm = Gm.AssetGetIndex("o_settings_menu_confirm");
        if (confirm >= 0 && Game.CallBuiltin("instance_exists", confirm).AsBool)
            return false;
        return true;
    }

    // The settings menu's Create makes its own tabs, and other mods hook the same Create for theirs (MSL's,
    // UI+'s - tabs of ours' parent, o_settings_tab). Ours goes in the next place down the column, counted from
    // the tabs that are there when we're asked - not a fixed slot, so it lands right whether or not those tabs
    // exist, and follows a patch or mod adding one.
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

        // Counted from this menu's own gui children (guiChildrenList): switching the language remakes the menu
        // before the old one is destroyed, so a scan of every tab instance alive reads double - the tab would
        // land at the column's bottom. The list is the menu's own, its tabs were added to it as they were made
        // (scr_guiContainerChildAdd), and the old menu's tabs are in the old menu's list, not this one.
        int tabs = Gm.AssetGetIndex("o_settings_tab");
        int count = 0;
        if (tabs >= 0)
        {
            var children = menu.Get("guiChildrenList");
            int total = Game.CallBuiltin("ds_list_size", children).AsInt;
            for (int i = 0; i < total; i++)
            {
                var child = Game.CallBuiltin("ds_list_find_value", children, i).AsInstance;
                if (!child.Exists)
                    continue;
                int kind = child.Get("object_index").AsInt;
                // (Either order: an ancestor check either way round, so the tab family is found however the
                // game's arguments go - a tab, ours or another mod's, of the menu's tab column.)
                if (kind == tabs || Game.CallBuiltin("object_is_ancestor", kind, tabs).AsBool
                    || Game.CallBuiltin("object_is_ancestor", tabs, kind).AsBool)
                    count++;
            }
        }
        int depth = menu.Get("depth").AsInt - 11;
        double x = menu.Get("adaptiveOffsetX").AsReal + 50;
        double y = menu.Get("adaptiveOffsetY").AsReal + 13 + TabStepY * count;
        var tab = Game.CallScript("scr_guiCreateInteractive", default, menu, index, depth, x, y).AsInstance;
        if (tab.IsNone || !tab.Exists)
            return;

        // The menu remembers the open tab by object; if it's ours, show its page as the game does for its own.
        if (Game.Global["settingsMenuTab"].AsInt == index)
            Game.CallBuiltinAs("event_user", tab, default, 0);
    }
}
