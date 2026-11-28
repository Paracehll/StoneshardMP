event_inherited();

if (instance_exists(owner))
{
    Arcane_Damage = (bArcane_Damage * (1 + (owner.Arcanistic_Power / 100)) * (1.05 - (scr_tile_distance_min(id, owner) * 0.05))) + scr_buff_param("Arcane_Damage");
    Hit_Chance = clamp(((bHit_Chance - owner.Miscast_Chance) * (1.05 - (scr_tile_distance_min(id, owner) * 0.05))) + scr_buff_param("Hit_Chance"), 5, 150);
    CRTD = clamp(((bCRTD + (0.5 * owner.Miracle_Power)) * (1.05 - (scr_tile_distance_min(id, owner) * 0.05))) + scr_buff_param("CRTD"), 125, 250);
    CRT = clamp(((bCRT + (0.5 * owner.Miracle_Chance)) * (1.05 - (scr_tile_distance_min(id, owner) * 0.05))) + scr_buff_param("CRT"), 0, 100);
    Armor_Piercing = clamp(((bArmor_Piercing + (owner.PRC - 10)) * (1.05 - (scr_tile_distance_min(id, owner) * 0.05))) + scr_buff_param("Armor_Piercing"), 0, 100);
    
    if (!is_player(owner))
    {
        suspicious_text = ds_list_find_value(global.other_hover, 37);
        state = "attack";
    }
}

target = -4;

if (skip_turn)
{
    skip_turn = false;
    exit;
}

if (is_player(owner))
{
    var _include_npc = false;
    
    with (o_NPC)
    {
        if (!is_neutral && is_player_enemy)
        {
            _include_npc = true;
            break;
        }
    }
    
    var _target_array = scr_enemy_count_around(VSN, false, false, true, id, _include_npc);
    var _size = array_length(_target_array);
    
    if (_size > 0)
    {
        var _priority_target = [];
        
        for (var i = 0; i < _size; i++)
        {
            var _target = _target_array[i];
            
            if (is_player(_target.last_attacker))
            {
                target = _target;
                break;
            }
        }
        
        if (!target)
        {
            var _min_distance = 10000;
            var _closest_targets = [];
            _size = array_length(_target_array);
            
            for (var i = 0; i < _size; i++)
            {
                var _target = _target_array[i];
                var _distance = scr_tile_distance_min(id, _target);
                
                if (_target.Arcane_Resistance < 100 && scr_enemy_vision_check(_target))
                {
                    if (_distance < _min_distance)
                    {
                        _min_distance = _distance;
                        _closest_targets = [];
                        array_push(_closest_targets, _target);
                    }
                    else if (_distance == _min_distance)
                    {
                        array_push(_closest_targets, _target);
                    }
                }
            }
            
            if (array_length(_closest_targets) > 0)
            {
                _closest_targets = array_shuffle(_closest_targets);
                target = _closest_targets[0];
            }
            else if (_size)
            {
                _target_array = array_shuffle(_target_array);
                target = _target_array[0];
                
                if (!scr_enemy_vision_check(target))
                    target = -4;
            }
        }
        
        if (target)
            event_user(2);
    }
}
else if (instance_exists(owner))
{
    var _owner_target = owner.target;
    
    if (!instance_is(_owner_target, 3804))
        _owner_target = -4;
    
    var _distance = scr_tile_distance(_owner_target, id);
    var _target = scr_nearest_not_self(owner.combat_array, true);
    target = (scr_tile_distance(id, _target) < _distance) ? _target : _owner_target;
    
    if (target)
        event_user(2);
}
