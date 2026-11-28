function scr_enemy_misc_mark()
{
    var _newgrid = o_controller.newgrid;
    
    if (faction_key == "Vampire")
    {
        with (o_coals_and_embers_tile)
        {
            if (astar_get_cell(_newgrid, grid_x, grid_y) != -1)
            {
                scr_collision_add(_newgrid, grid_x, grid_y, 1, false);
                tile_mark_pathfind_swap = true;
            }
        }
        
        with (o_blood_puddle)
        {
            if (astar_get_cell(_newgrid, grid_x, grid_y) != -1)
            {
                scr_collision_add(_newgrid, grid_x, grid_y, 1, false);
                tile_mark_pathfind_swap = true;
            }
        }
        
        with (o_vampire_rune)
        {
            if (astar_get_cell(_newgrid, grid_x, grid_y) != -1)
            {
                scr_collision_add(_newgrid, grid_x, grid_y, 1, false);
                tile_mark_pathfind_swap = true;
            }
        }
    }
    
    var _validate = true;
    
    if (is_poly_cell && (state == "move_to_start" || state == "attack"))
        _validate = false;
    
    var _distance = 1;
    
    if (is_unit_runic_boulder_crash)
    {
        _validate = true;
        _distance = 0;
    }
    
    if (_validate)
    {
        with (o_runic_boulder)
        {
            if (scr_tile_distance_min(id, other.id) > _distance)
                scr_collision_add(_newgrid, grid_x, grid_y, 2 + (scr_tile_distance_min(id, other.id) * 2), false);
        }
        
        with (o_stone_spikes_instance)
        {
            if (scr_tile_distance_min(id, other.id) > _distance)
                scr_collision_add(_newgrid, grid_x, grid_y, 2 + (scr_tile_distance_min(id, other.id) * 2), false);
        }
    }
}
