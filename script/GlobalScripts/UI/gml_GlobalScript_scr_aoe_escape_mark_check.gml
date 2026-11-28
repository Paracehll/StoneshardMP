function scr_aoe_escape_mark_check(arg0, arg1, arg2)
{
    if (is_unit_in_attack_AOE_ignore && (state == "move_to_start" || state == "attack"))
        return false;
    
    var _priority = scr_enemy_tile_priority(id, arg0, arg1, true, arg2);
    _priority = astar_type_unit_data_validate(pathfind_unit_data, astar_type_get(global.astar_type_grid, arg0, arg1), _priority);
    
    if (_priority < 0)
        return true;
    
    return false;
}
