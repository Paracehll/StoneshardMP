using StoneForge;

namespace StoneshardMP.Features.Menu;

// The game's Settings menu keeps an "MP" tab, alongside the vanilla ones and UI+'s: the game draws and clicks it
// as one of its own tabs (a child of o_settings_tab). Opening it clears the menu's right container and remembers
// the tab, as for its own; the page itself is drawn over that container by the mod's StoneForge page (MpTab).
// The tab's label is the menu.mpTab text, read as the instance is made - the menu remakes itself when the
// language changes, so the label follows what the game is on.
public sealed class MpSettingsTab : GameObject
{
    private readonly ModLocalization _texts;

    public MpSettingsTab(ModLocalization texts) : base("mp_tab", "o_settings_tab") => _texts = texts;

    protected override void OnCreate(Instance self)
    {
        // (By the id, not the borrowed pointer - see Effect.OnCreate.)
        Instance me = self.Persist();
        me.Set("text", _texts.Get("menu.mpTab"));
    }
}
