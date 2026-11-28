event_inherited();
var _is_player = is_player(target);

if (_is_player)
{
    if (!scr_is_weapon_type_shooting())
    {
        instance_destroy();
        exit;
    }
}

var _wd = owner.PRC;
var _hc = 59 + (1 * owner.ranged_skill_learned);
var _knockback_chance = 3 * owner.STR;
var _immob_chance = 3 * owner.AGL;
var _stagger_chance = 3 * owner.PRC;

with (target)
{
    range_stay_force = true;
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Hit_Chance", _hc);
    ds_map_add(other.data, "Weapon_Damage", _wd);
    ds_map_add(other.data, "Bonus_Range", 10);
    var _enemy_count;
    
    if (_is_player)
        _enemy_count = scr_enemy_count_player(4);
    else
        _enemy_count = scr_enemy_count_around(4, false, false, false);
    
    if (_enemy_count)
    {
        ds_map_add(other.data, "Knockback_Chance", _knockback_chance * _enemy_count);
        ds_map_add(other.data, "Immob_Chance", _immob_chance * _enemy_count);
        ds_map_add(other.data, "Stagger_Chance", _stagger_chance * _enemy_count);
    }
    
    if (scr_passive_skill_is_open(6499, id))
    {
        ds_map_add(other.data, "Armor_Piercing", 5);
        ds_map_add(other.data, "Bodypart_Damage", 5);
        var _isSling = isSlingman;
        var _enemy_array = -1;
        
        if (_is_player)
        {
            with (o_bird_parent)
                is_neutral = false;
            
            _enemy_array = scr_enemy_count_player(VSN, true, false, false, true, false);
            
            with (o_bird_parent)
                is_neutral = true;
        }
        else
        {
            _enemy_array = scr_enemy_count_around(VSN, false, false, true);
        }
        
        var _size = array_length(_enemy_array);
        
        for (var i = 0; i < _size; i++)
        {
            with (_enemy_array[i])
            {
                scr_temp_effect_update(6091, id, "Physical_Resistance", -5, 4, 2);
                
                if (_isSling)
                {
                    scr_temp_effect_update(6091, id, "Stun_Resistance", -5, 4, 2);
                    scr_temp_effect_update(6091, id, "Knockback_Resistance", -5, 4, 2);
                }
            }
        }
    }
}
