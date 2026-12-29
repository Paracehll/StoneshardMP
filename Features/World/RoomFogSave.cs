using StoneForge;

namespace StoneshardMP.Features.World;

// The fog of the room we're in lives in o_fogrender's grid until the room ends: its user event 1 (the game's fogSave)
// writes it into locationsFogDataMap, and nothing ever calls that. A save would keep the fog as the room was entered -
// and a client rejoining would lose what it explored since, because the fog it loads is its character's, sent back to
// the host. So every save first writes the fog into the map, as the room's end would.
// And a fog in the map at another size than the room being entered is cleared as its fogrender is made (Guard): left
// over from that room's last building when a dungeon was reset and remade in another game (the reset's deletions are
// shared now - QuestSync's scr_globaltile_reset - but a character's fog merged back at a join, or re-saved leaving a
// floor the reset had remade elsewhere, can still be here), read into this room's grid it lays its explored tiles at
// other cells: the fog of war lit in patches where nobody has looked. A string the game saves is one digit a cell of
// the grid it was saved from, so one of another length isn't this room's.
public sealed class RoomFogSave
{
    private readonly ModContext _context;

    public RoomFogSave(ModContext context)
    {
        _context = context;
        SaveData.OnSaving(context, _ => Save());
        context.OnCode("gml_Object_o_fogrender_Create_0", after: (fogrender, _) => Guard(fogrender));
    }

    private static void Save()
    {
        if (!Gm.InGame)
            return;
        foreach (Instance fogrender in Instances.All(GameObjectId.o_fogrender))
            if (!fogrender.IsNone && fogrender.Exists)
                Game.CallBuiltinAs("event_user", fogrender, fogrender, 1);
    }

    // The room just made: its fog as the game loaded it, if it's another size's, cleared (all fogged, as a fresh room)
    // and taken out of the map, so this room's own fog is the one saved when it ends.
    private void Guard(Instance fogrender)
    {
        if (fogrender.IsNone || !fogrender.Exists)
            return;
        GmValue tiles = fogrender.Get("fogTiles");
        string tag = fogrender.Get("fogmapTag").AsString ?? "";
        if (tiles.Kind != GmKind.Real || tag.Length == 0
            || Game.Global["locationsFogDataMap"].AsDsMap is not { } fog || !fog.Has(tag))
            return;
        int cells = Game.CallBuiltin("ds_grid_width", tiles).AsInt * Game.CallBuiltin("ds_grid_height", tiles).AsInt;
        string saved = fog[tag].AsString ?? "";
        if (saved.Length == cells)
            return;
        Game.CallBuiltin("ds_grid_clear", tiles, 1);
        fog.Remove(tag);
        _context.Log($"Room fog {tag}: a saved fog of {saved.Length} cells for a room of {cells} - cleared (it was another building of this place)");
    }
}
