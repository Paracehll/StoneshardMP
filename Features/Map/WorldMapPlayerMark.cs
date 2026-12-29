using StoneForge;

namespace StoneshardMP.Features.Map;

// Another player's marker on the world map. The game's own map-mark machinery places and clips its player sprite,
// and its map interactives give it the usual hover window; our nameplate draws with it, in the same GUI-world pass.
public sealed class WorldMapPlayerMark : GameObject
{
    private readonly WorldMapPlayers _players;

    public WorldMapPlayerMark(WorldMapPlayers players) : base("world_map_player", "o_globalmapMarkHover")
    {
        _players = players;
        Sprite = "s_glmap_mark_Player";
    }

    // The inherited Draw draws and clips the marker first; the tint goes over it, the name over both (not in place
    // of either).
    protected override void OnDraw(Instance self)
    {
        _players.DrawTint(self);
        _players.DrawName(self);
    }
}
