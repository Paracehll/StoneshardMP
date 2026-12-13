using StoneForge;

namespace StoneshardMP.Features.Areas;

// A big unit's footprint on the position grid (o_controller.posgrid) - the grid the game finds a unit by: what a
// click targets, what a skill's area counts, what a path sees standing there. A unit of more than one cell
// (is_poly_cell: the ancient troll, 3x1, the manticore, the rockeater queen) is written into every one of its
// placelist cells by the game's own scr_enemy_poly_cell_posgrid_fill, but only as it moves (scr_turn). A unit that
// has stood still since it was made - a room's troll, a follower's copy bound where it already stands - keeps its
// middle cell alone in it, so its side cells read empty: a click on them finds nothing, and the skill areas drawn
// around it come out a cell short on each side.
internal static class PolyCells
{
    // Fills the unit's footprint in the position grid, as the game does on a move: every cell its own poly fill
    // marked (poly_cell_mask - a wall or another unit at spawn isn't ours) that's empty or already names the unit.
    // A cell another unit stands on is left alone. Does nothing for a unit that isn't big.
    public static void Occupy(Instance unit)
    {
        if (unit.IsNone || !unit.Exists || !unit.Get("is_poly_cell").AsBool)
            return;
        if (unit.Get("placelist").AsArray is not { } placelist || Units.Current() is not { } grids)
            return;
        GmArray? mask = unit.Get("poly_cell_mask").AsArray;
        Cell at = Units.CellOf(unit);
        Instance self = unit.Persist();
        for (int i = 0, part = 0; i + 1 < placelist.Length; i += 2, part++)
        {
            // (The cells the game's own fill took: one it couldn't - a wall, another unit - isn't ours to occupy.)
            if (mask != null && part < mask.Length && !mask[part].AsBool)
                continue;
            int x = at.X + placelist[i].AsInt, y = at.Y + placelist[i + 1].AsInt;
            Instance there = Instance.Of(Game.CallScript("ds_grid_get_ext", grids.Controller, grids.Positions, x, y, -4));
            // (Another unit there - culled ones count, they're still in the world - is left alone; an empty cell, a
            // stale id, or our own is ours to take, as the game's fill takes it.)
            if (!there.IsNone && !there.Equals(self) && !there.IsGone)
                continue;
            Game.CallScript("ds_grid_set_ext", grids.Controller, grids.Positions, x, y, self);
        }
    }
}
