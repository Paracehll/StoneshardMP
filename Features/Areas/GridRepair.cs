using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;

namespace StoneshardMP.Features.Areas;

// Cells the game believes a unit stands on, with none there: freed. A unit's cell is blocked in the room's path grid
// (o_controller.newgrid: scr_collision_add_enemy - 1000000 there, and 18 in its cleangrid, where a wall or a thing has
// 1000000) and named in its position grid (o_controller.posgrid - what a click, a skill's area and a shot find a
// unit by), and freed as it leaves. Where players are together, units move in ways the game's own walking doesn't -
// other players' stand-ins snapped to where their player is, the owner's units moved by another game's knockback or
// swap, copies made and taken away - and a cell some of those left stayed blocked in one grid or named in the other:
// nobody could go there, enemies neither, shots stopped at nothing standing there, until a player walked over it, or
// the room was loaded again (#37). Every couple of seconds, while other players are here, the cells around each
// player are put right: a path cell blocked for a unit, and a position cell naming one, with no unit on it - its
// reserved cell and, while it walks, the one it physically stands on (a big one's footprint, both) - are freed as
// the game frees one; and a unit standing on a cell neither grid has it on (made there and never moved -
// UnitGrids) is registered in both, so nothing walks onto it meanwhile.
internal sealed class GridRepair
{
    private const int Every = 120;
    private const int ReachX = 20, ReachY = 14;
    private const double Blocked = 1000000, ForUnit = 18;
    private readonly ModContext _context;
    private readonly PlayerManager _players;
    private int _frame;

    public GridRepair(ModContext context, PlayerManager players)
    {
        _context = context;
        _players = players;
    }

    public void Tick()
    {
        if (++_frame % Every != 0 || !Gm.InGame || _players.ObjectIndex < 0)
            return;
        List<Instance> standIns = Instances.All(_players.ObjectIndex, includeCulled: true);
        if (standIns.Count == 0 || Units.Current() is not { } grids)
            return;
        GmValue path = Field(grids.Collisions, "grid");
        GmValue clean = Field(Field(grids.Controller, "cleangrid"), "grid");
        if (path.Kind != GmKind.Real || clean.Kind != GmKind.Real)
            return;
        int width = Game.CallBuiltin("ds_grid_width", path).AsInt, height = Game.CallBuiltin("ds_grid_height", path).AsInt;

        // (The cells a unit stands on - its reserved cell (a big one's footprint with it) and the one it
        // physically stands on while walking there - off screen too. Nothing beside those: a cell a unit
        // left one step behind it is beside it now, and was freed by nobody while this protected its
        // neighbours: it stood until the unit walked onto it again, or away.)
        List<Instance> units = Instances.All(GameObjectId.o_unit, includeCulled: true);
        var held = new HashSet<(int, int)>();
        foreach (Instance unit in units)
        {
            if (unit.Get("xx").Kind != GmKind.Real || unit.Get("x").Kind != GmKind.Real)
                continue;
            AddFootprint(held, unit, Units.CellOf(unit));
            AddFootprint(held, unit, Cell.At(unit.Get("x").AsReal, unit.Get("y").AsReal));
        }

        var looked = new HashSet<(int, int)>();
        int freed = 0, cleared = 0;
        foreach (Instance player in standIns.Append(OurPlayer.Instance).Where(p => !p.IsNone && p.Exists))
        {
            int px = (int)Math.Floor(player.Get("x").AsReal / 26), py = (int)Math.Floor(player.Get("y").AsReal / 26);
            for (int x = Math.Max(0, px - ReachX); x <= Math.Min(width - 1, px + ReachX); x++)
                for (int y = Math.Max(0, py - ReachY); y <= Math.Min(height - 1, py + ReachY); y++)
                {
                    if (!looked.Add((x, y)) || held.Contains((x, y)))
                        continue;
                    if (Game.CallBuiltin("ds_grid_get", clean, x, y).AsReal == ForUnit
                        && Game.CallBuiltin("ds_grid_get", path, x, y).AsReal == Blocked)
                    {
                        // (As the controller - the grid its first argument: as Units.Move frees one.)
                        Game.CallScript("scr_collision_clear", grids.Controller, grids.Collisions, x, y, true);
                        freed++;
                        continue;
                    }
                    // (A position cell naming a unit that isn't there - gone, or standing on another cell:
                    // a shot stops at it and a step onto it is refused, until the unit it names comes onto
                    // it itself. Things standing in the position grid are left alone.)
                    GmValue standing = Game.CallBuiltin("ds_grid_get", grids.Positions, x, y);
                    if (standing.Kind != GmKind.Real || standing.AsReal == -4 || standing.AsReal == 0)
                        continue;
                    Instance occupant = Instance.Of(standing);
                    if (!occupant.IsNone && (occupant.IsGone || IsUnit(occupant)))
                    {
                        Game.CallScript("ds_grid_set_ext", grids.Controller, grids.Positions, x, y, -4);
                        cleared++;
                    }
                }
        }

        // (A unit looked at standing on a cell neither grid has it on: registered in both (UnitGrids) -
        // made or bound where it stands, it was in the position grid only, or in neither, and the other
        // game walked onto it. Our own player is the game's to register, and does it itself.)
        int latched = 0;
        foreach (Instance unit in units)
        {
            if (unit.IsNone || unit.IsGone || !unit.Exists || unit.IsCulled
                || unit.Get("object_index").AsInt == (int)GameObjectId.o_player
                || unit.Get("xx").Kind != GmKind.Real)
                continue;
            Cell at = Units.CellOf(unit);
            if (!looked.Contains((at.X, at.Y)))
                continue;
            Instance occupant = Instance.Of(Game.CallBuiltin("ds_grid_get", grids.Positions, at.X, at.Y));
            bool registered = occupant.Equals(unit.Persist())
                && (unit.Get("is_poly_cell").AsBool
                    || Game.CallBuiltin("ds_grid_get", path, at.X, at.Y).AsReal == Blocked
                    || Game.CallBuiltin("ds_grid_get", clean, at.X, at.Y).AsReal == Blocked);
            if (!registered && UnitGrids.Register(unit, grids))
                latched++;
        }
        if (freed > 0)
            _context.Log($"Freed {freed} cell(s) blocked for a unit that wasn't there");
        if (cleared > 0)
            _context.Log($"Cleared {cleared} position-grid cell(s) naming a unit that wasn't there");
        if (latched > 0)
            _context.Log($"Registered {latched} unit(s) missing from the room's grids");
    }

    // A unit's cell, and a big one's footprint cells with it, held by the scan: nothing there is freed.
    private static void AddFootprint(HashSet<(int, int)> held, Instance unit, Cell at)
    {
        held.Add((at.X, at.Y));
        if (!unit.Get("is_poly_cell").AsBool || unit.Get("placelist").AsArray is not { } placelist)
            return;
        for (int i = 0; i + 1 < placelist.Length; i += 2)
            held.Add((at.X + placelist[i].AsInt, at.Y + placelist[i + 1].AsInt));
    }

    // Whether an instance is one of the game's units (o_unit and its children - the player among them):
    // a position cell naming one of those, with none standing there, is a ghost; a thing's is not.
    private static bool IsUnit(Instance unit)
        => Gm.ObjectIsAncestor(unit.Get("object_index").AsInt, (int)GameObjectId.o_unit);

    // A field of the game's grid holders - a struct, or an instance.
    private static GmValue Field(GmValue holder, string name) => holder.Kind switch
    {
        GmKind.Struct => Game.CallBuiltin("variable_struct_get", holder, name),
        _ => Instance.Of(holder) is { IsNone: false } instance && instance.Exists ? instance.Get(name) : GmValue.Undefined,
    };

    private static GmValue Field(Instance holder, string name) => holder.Exists ? holder.Get(name) : GmValue.Undefined;
}
