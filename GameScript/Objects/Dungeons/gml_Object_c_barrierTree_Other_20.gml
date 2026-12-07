event_inherited();

with (o_controller)
{
    wallgrid_add(other.grid_x, other.grid_y, 1);
    
    if (other.addInTreesGrid)
        scr_fillGridAround(treesGrid, other.grid_x, other.grid_y, 1, 1, 0, true);
}
