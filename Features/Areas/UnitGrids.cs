using StoneForge;

namespace StoneshardMP.Features.Areas;

// A unit put in both of the room's occupancy grids at the cell it stands on: the position grid
// (o_controller.posgrid - what a click, a skill's area and a shot find a unit by) and the path grid
// (o_controller.newgrid: its cell blocked for a unit, 18 in its cleangrid - what pathing goes around and
// what a unit's own step refuses to walk onto). The mod's own makings reach one grid at most on their own:
// scr_enemy_create (Units.Create) writes the position grid only, a mod object's creation neither, and
// Units.Move - the call that writes both - does nothing at all for a unit already on its cell. A copy made
// or bound where the owner has it therefore stood in one grid only: the other game could walk onto its
// cell (the follower's player onto a copy, the owner's enemy onto a client's stand-in - the two drawn on
// one tile), and a cell taken over by the other unit's step then read with nobody on it. Registering as
// the unit is made, bound and settled puts it in both, where it's free to take; where another live unit
// stands, nothing is written - that unit's own move, or the roster putting this one there once it has
// gone, settles it. A wall's or a thing's cell (1000000 in the cleangrid) keeps its mark in the path grid.
internal static class UnitGrids
{
    private const double StuffCell = 1000000;

    /// <summary>The unit registered in both grids at its cell. False where another live unit stands on its
    /// cell (nothing written) or there's no unit to register.</summary>
    public static bool Register(Instance unit)
    {
        if (Units.Current() is not { } grids)
            return false;
        return Register(unit, grids);
    }

    /// <summary>The unit in both grids at its cell, as the class says. False where another live unit
    /// stands on its cell (nothing written) or there's no unit to register.</summary>
    public static bool Register(Instance unit, Units.Grids grids)
    {
        if (unit.IsNone || unit.IsGone || !unit.Exists)
            return false;
        unit = unit.Persist();
        Cell cell = Units.CellOf(unit);
        GmValue clean = CleanGrid(grids);
        if (clean.Kind != GmKind.Real || cell.X < 0 || cell.Y < 0
            || cell.X >= Game.CallBuiltin("ds_grid_width", clean).AsInt
            || cell.Y >= Game.CallBuiltin("ds_grid_height", clean).AsInt)
            return false;
        Instance occupant = Instance.Of(Game.CallScript("ds_grid_get_ext", grids.Controller, grids.Positions, cell.X, cell.Y, -4));
        if (!occupant.IsNone && !occupant.IsGone && !occupant.Equals(unit))
            return false;
        if (!occupant.Equals(unit))
            Game.CallScript("ds_grid_set_ext", grids.Controller, grids.Positions, cell.X, cell.Y, unit);
        if (Game.CallBuiltin("ds_grid_get", clean, cell.X, cell.Y).AsReal != StuffCell)
            Game.CallScript("scr_collision_add_enemy", grids.Controller, grids.Collisions, cell.X, cell.Y);
        if (unit.Get("is_poly_cell").AsBool)
        {
            // (Its whole footprint in the path grid, as its move fills it, and in the position grid where
            // the game's fill took the cell - PolyCells.)
            Game.CallScript("scr_enemy_poly_cell_fill", unit, cell.X, cell.Y);
            PolyCells.Occupy(unit);
        }
        return true;
    }

    // The cleangrid's own grid (o_controller.cleangrid is a holder struct, like the path grid's).
    internal static GmValue CleanGrid(Units.Grids grids) => Field(Field(grids.Controller, "cleangrid"), "grid");

    // A field of the game's grid holders - a struct, or an instance (as GridRepair reads them).
    private static GmValue Field(GmValue holder, string name) => holder.Kind switch
    {
        GmKind.Struct => Game.CallBuiltin("variable_struct_get", holder, name),
        _ => Instance.Of(holder) is { IsNone: false } instance && instance.Exists ? instance.Get(name) : GmValue.Undefined,
    };

    private static GmValue Field(Instance holder, string name) => holder.Exists ? holder.Get(name) : GmValue.Undefined;
}
