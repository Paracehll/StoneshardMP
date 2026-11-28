function scr_enemy_pf_update()
{
    var _is_undead = typeID == "undead";
    var _is_proselyte = faction_key == "Vampire";
    var _is_flying = is_flying;
    var _is_flee = state == "flee";
    is_trap_path_validate = false;
    pathfind_script = pathfind_script_default;
    pf_aoe_escape = false;
    
    if (_is_undead)
    {
        if (state == "idle" || state == "search")
        {
            pathfind_script = pathfind_script_default;
            pathfind_undead = false;
            _is_undead = false;
        }
        else
        {
            pathfind_script = astar_grid_path_undead;
            pathfind_undead = true;
        }
    }
    
    if (_is_flying)
        pathfind_script = astar_grid_path_flying;
    
    isUndead = _is_undead;
}
