function scr_search_player()
{
    if (scr_agred())
    {
        if (instance_exists(target))
        {
            var _key = string(target.id);
            var _damage = ds_map_find_value(Received_Damage_Priority, _key);
            
            if (__is_undefined(_damage))
                ds_map_add(Received_Damage_Priority, _key, 15);
            else
                ds_map_replace(Received_Damage_Priority, _key, _damage + 15);
        }
    }
    
    if (ds_list_empty(lock_turn))
    {
        var _x = susp_x;
        var _y = susp_y;
        
        if (susp_x == x && susp_y == y)
        {
            _x = scr_round_cell(susp_x + random_range(260, -260)) + 13;
            _y = scr_round_cell(susp_y + random_range(260, -260)) + 13;
        }
        
        scr_enemy_priority_path_target(_x, _y);
        
        if (alarmPercent < 10)
        {
            is_suspicious = false;
            suspicious_text = ds_list_find_value(global.other_hover, 35);
            
            if (scr_actionsLogVisible())
                scr_actionsLog("enemyUnaware", [scr_actionsLogGetName(id)]);
        }
    }
}
