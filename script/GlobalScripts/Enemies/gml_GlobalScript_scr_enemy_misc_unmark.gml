function scr_enemy_misc_unmark()
{
    var _newgrid = o_controller.newgrid;
    
    if (faction_key == "Vampire")
    {
        with (o_coals_and_embers_tile)
        {
            if (tile_mark_pathfind_swap)
            {
                scr_collision_add(_newgrid, grid_x, grid_y, tile_grid_weight, false);
                tile_mark_pathfind_swap = false;
            }
        }
        
        with (o_blood_puddle)
        {
            if (tile_mark_pathfind_swap)
            {
                scr_collision_add(_newgrid, grid_x, grid_y, tile_grid_weight, false);
                tile_mark_pathfind_swap = false;
            }
        }
        
        with (o_vampire_rune)
        {
            if (tile_mark_pathfind_swap)
            {
                scr_collision_add(_newgrid, grid_x, grid_y, tile_grid_weight, false);
                tile_mark_pathfind_swap = false;
            }
        }
    }
    
    with (o_runic_boulder)
        scr_collision_add(_newgrid, grid_x, grid_y, 1000000, false);
    
    with (o_stone_spikes_instance)
        scr_collision_add(_newgrid, grid_x, grid_y, 1000000, false);
}
