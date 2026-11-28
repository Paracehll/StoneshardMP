function scr_trap_find_enemy()
{
    if (is_simple)
        return 0;
    
    var _count = 0;
    var _enemy_id = id;
    
    with (o_trap)
    {
        _count++;
        
        if (ds_list_find_index(_enemy_id.trap_found_list, id) < 0)
        {
            if (faction_key == _enemy_id.faction_key || faction_key == _enemy_id.subfaction_key)
            {
                ds_list_add(_enemy_id.trap_found_list, id);
            }
            else
            {
                var R = scr_tile_distance(id, _enemy_id);
                
                if (R <= _enemy_id.VSN)
                {
                    var _find_chance = 0;
                    
                    if (R == 0)
                        _find_chance = 100;
                    else
                        _find_chance = ((0.75 * _enemy_id.PRC) / R) + _enemy_id.Trap_Awareness;
                    
                    if (scr_chance_value(_find_chance))
                        ds_list_add(_enemy_id.trap_found_list, id);
                }
            }
        }
    }
}
