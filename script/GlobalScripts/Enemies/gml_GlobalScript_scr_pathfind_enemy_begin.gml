function scr_pathfind_enemy_begin()
{
    if (isUndead)
    {
        scr_enemy_misc_mark();
        scr_enemy_enemy_mark();
        exit;
    }
    
    scr_enemy_misc_mark();
    scr_enemy_enemy_mark();
    
    if (is_o_NPC_ancestor)
        scr_NPC_road_region_mark();
    
    if (is_pyrophobic)
        scr_enemy_pyrophobia_mark();
    
    if (is_poly_cell)
    {
        with (o_controller)
            ds_grid_clear(newgrid.temp_grid, -4);
        
        var _id = id;
        
        with (o_unit)
        {
            if (id != _id)
                scr_enemy_unit_fill_around(id, 100, 1, false);
        }
        
        with (o_runic_boulder)
            scr_enemy_unit_fill_around(id, 1000000, 1, false);
        
        with (o_stone_spikes_instance)
            scr_enemy_unit_fill_around(id, 1000000, 1, false);
    }
}
