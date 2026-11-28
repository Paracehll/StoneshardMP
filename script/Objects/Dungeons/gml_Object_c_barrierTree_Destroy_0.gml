event_inherited();

with (o_controller)
{
    scr_collision_clear(newgrid, other.grid_x, other.grid_y);
    wallgrid_remove(other.grid_x, other.grid_y, 1);
    
    if (other.addInTreesGrid)
        scr_fillGridAround(treesGrid, other.grid_x, other.grid_y, 0, 1, 0, true);
}
