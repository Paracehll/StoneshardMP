function scr_restore_hp(arg0, arg1, arg2 = "N/A")
{
    with (arg0)
    {
        arg1 = math_round((arg1 * Healing_Received) / 100);
        
        if (arg1 <= 0 || HP < 1)
            break;
        
        scr_skill_call_buff(3146, id, arg1);
        var _maxHP = math_round((max_hp * Health_Threshold) / 100);
        var _healthGain = arg1 - (_maxHP - HP);
        var _newHP = min(_maxHP, max(0, HP + arg1));
        
        if (_newHP > HP && scr_actionsLogVisible())
        {
            var _differenceHP = floor(_newHP - HP);
            
            if (arg2 == "N/A")
                arg2 = "~w~" + scr_actionsLogGetWord("regeneration") + "~/~";
            
            scr_damage_info(arg0, "+" + string(_differenceHP), false, make_colour_rgb(114, 222, 142));
            scr_actionsLog("healthRestore", [scr_actionsLogGetName(arg0), _differenceHP, arg2]);
        }
        
        HP = _newHP;
        
        if (_healthGain > 0)
        {
            var extra_k = 0;
            
            if (is_player())
            {
                if (instance_exists(o_pass_skill_study_of_anatomy))
                {
                    if (o_pass_skill_study_of_anatomy.is_open)
                        extra_k = 0.1;
                }
            }
            
            var DamagedBodyparts = 0;
            var key = ds_map_find_first(Body_Parts_map);
            
            repeat (ds_map_size(Body_Parts_map))
            {
                var condition = ds_map_find_value(Body_Parts_map, key);
                
                if (condition < 100)
                    DamagedBodyparts++;
                
                key = ds_map_find_next(Body_Parts_map, key);
            }
            
            if (DamagedBodyparts > 0)
            {
                key = ds_map_find_first(Body_Parts_map);
                
                repeat (ds_map_size(Body_Parts_map))
                {
                    var k = 0.4;
                    var wound = ds_map_find_value(Body_Parts_map, key);
                    
                    for (var i = 1; i < 3; i++)
                    {
                        var injury = __asset_get_index("o_db_inj_" + key + string(i));
                        
                        if (scr_instance_exists_in_list(injury))
                        {
                            k = 0.25;
                            break;
                        }
                    }
                    
                    var conditions_restore = (k + extra_k) * ((100 * (_healthGain / max_hp)) / DamagedBodyparts);
                    ds_map_replace(Body_Parts_map, key, min(wound + conditions_restore, injury_point));
                    key = ds_map_find_next(Body_Parts_map, key);
                }
            }
        }
    }
}
