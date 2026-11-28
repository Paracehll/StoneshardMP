function scr_enemy_next_tile_mark_get(arg0, arg1, arg2, arg3 = true)
{
    if (is_unit_in_attack_AOE_ignore && (state == "move_to_start" || state == "attack"))
        return false;
    
    var _priority = scr_enemy_tile_priority(id, arg0, arg1, true, arg3);
    _priority = astar_type_unit_data_validate(pathfind_unit_data, astar_type_get(global.astar_type_grid, arg0, arg1), _priority);
    
    if (_priority < 0)
        return true;
    
    return false;
}
