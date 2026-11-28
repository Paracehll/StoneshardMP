event_inherited();
var _halt_is_open = false;
var _is_sleep = false;

if (instance_exists(o_pass_skill_halt) && o_pass_skill_halt.is_open)
    _halt_is_open = true;

with (o_player)
{
    _is_sleep = scr_instance_exists_in_list(5925);
    
    if (!_is_sleep)
    {
        var n_debuff = 0;
        
        if (!_halt_is_open)
        {
            var _size = ds_list_size(buffs);
            
            for (var i = 0; i < _size; i++)
            {
                var _buff = ds_list_find_value(buffs, i);
                
                if (instance_exists(_buff) && object_is_ancestor(_buff.object_index, o_debuff))
                {
                    n_debuff++;
                    
                    if (object_is_ancestor(_buff.object_index, o_wound))
                        n_debuff += (_buff.form - 1);
                }
            }
        }
        
        var _hp = max(2, 20 - (4 * n_debuff));
        ds_map_replace(other.data, "MP_Restoration", max(5, 50 - (5 * n_debuff)));
        ds_map_replace(other.data, "Health_Restoration", _hp);
        ds_map_replace(other.data, "EVS", -200);
        ds_map_replace(other.data, "PRR", -200);
        ds_map_replace(other.data, "CTA", -200);
        ds_map_replace(other.data, "VSN", -other.VSN);
        ds_map_replace(other.data, "Fatigue_Change", -0.01);
        ds_map_replace(other.data, "Hunger_Change", min(0.06 * power(3 - (HP / max_hp) - (Health_Threshold / 100), 4), 0.3));
        ds_map_replace(other.data, "Thirst_Change", min(0.06 * power(2 - (MP / max_mp), 4), 0.3));
    }
}

if (!first_turn)
{
    var _no_enemy = scr_rest_enemies_check();
    var _no_debuff = scr_rest_debuffs_check();
    
    if (_halt_is_open && _no_enemy && _no_debuff && !_is_sleep)
    {
        with (scr_instance_exists_in_list(6057, o_player.buffs))
            duration++;
    }
}
