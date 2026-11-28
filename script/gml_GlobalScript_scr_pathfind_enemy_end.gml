function scr_pathfind_enemy_end()
{
    if (isUndead)
    {
        scr_enemy_misc_unmark();
        scr_enemy_enemy_unmark();
        exit;
    }
    
    scr_enemy_misc_unmark();
    scr_enemy_enemy_unmark();
    
    if (is_o_NPC_ancestor)
        scr_NPC_road_region_unmark();
    
    if (is_pyrophobic)
        scr_enemy_pyrophobia_unmark();
    
    if (is_poly_cell)
    {
        var _id = id;
        
        with (o_unit)
        {
            if (id != _id)
                scr_enemy_unit_return_around(id);
        }
        
        with (o_runic_boulder)
            scr_enemy_unit_return_around(id);
        
        with (o_stone_spikes_instance)
            scr_enemy_unit_return_around(id);
    }
}
