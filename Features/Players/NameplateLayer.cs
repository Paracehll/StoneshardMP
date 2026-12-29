using StoneForge;

namespace StoneshardMP.Features.Players;

// The layer the players' nameplates and speech clouds draw on: the game's own floating-name depth
// (o_nameplate's Create: -11025). Over the world's buildings, which share a stand-in's depth and would cover
// them; under the game's whole UI stack - the HUD (-12150), menus (-12500) and the black screen (-14000) -
// which a Draw End would sit over. One persistent, parentless instance, parked off screen where the culling
// controller leaves it (it only takes o_cullingParent's children), whose Draw draws every player's.
public sealed class NameplateLayer : GameObject
{
    private readonly PlayerManager _manager;
    private Instance _instance;

    public NameplateLayer(PlayerManager manager) : base("nameplates", "")
    {
        _manager = manager;
        Persistent = true;
    }

    // Replaces the default Draw: a parentless object's Draw stub is draw_self(), and this instance has no
    // sprite - the game throws "trying to draw non-existing sprite" at it. Our OnDraw is all it draws.
    protected override bool ReplacesDraw => true;

    // Made once the game has the object - a new object joins the game data at the game's next start, and
    // till then there's nothing to make (the log says so). Persistent, so a room change doesn't take it;
    // it draws nothing but live stand-ins' names, so it can sit through menus and single-player.
    public void Ensure()
    {
        if (Index >= 0 && Game.Running && (_instance.IsNone || !_instance.Exists))
            _instance = Create(-10000, -10000, PlayerManager.NameplateDepth);
    }

    protected override void OnDraw(Instance self) => _manager.DrawOverlays();
}
