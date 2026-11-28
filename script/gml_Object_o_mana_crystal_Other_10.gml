if (is_cast_spell)
{
    is_cast_spell--;
    exit;
}

event_inherited();

if (instance_exists(owner))
{
    Arcane_Damage = (bArcane_Damage * (1 + (owner.Arcanistic_Power / 100)) * (1.05 - (scr_tile_distance_min(id, owner) * 0.05))) + scr_buff_param("Arcane_Damage");
    Miracle_Chance = clamp(((bMiracle_Chance + (0.5 * owner.Miracle_Chance)) * (1.05 - (scr_tile_distance_min(id, owner) * 0.05))) + scr_buff_param("Miracle_Chance"), 0, 100);
    Miracle_Power = clamp(((bMiracle_Power + (0.5 * owner.Miracle_Power)) * (1.05 - (scr_tile_distance_min(id, owner) * 0.05))) + scr_buff_param("Miracle_Power"), 125, 250);
    PRC = clamp(((bPRC + (owner.PRC - 10)) * (1.05 - (scr_tile_distance_min(id, owner) * 0.05))) + scr_buff_param("PRC"), 2, 30);
    
    if (!is_player(owner))
    {
        suspicious_text = ds_list_find_value(global.other_hover, 37);
        state = "attack";
    }
    
    if (skip_turn)
    {
        skip_turn = false;
        exit;
    }
    
    if (ds_list_empty(lock_spells))
    {
        var _target_array = [];
        var _filter_array = [];
        var _target = !is_player(owner) ? owner.target : -4;
        
        if (_target != -4 && !instance_is(_target, 3804))
            _target = -4;
        
        if (_target != -4)
        {
            if (scr_tile_distance(id, _target) <= range)
            {
                array_push(_target_array, _target);
                
                if (instance_exists(o_player) && !is_player(_target) && scr_tile_distance(id, 5376) <= range)
                    array_push(_target_array, o_player.id);
            }
        }
        else
        {
            var _include_npc = is_player(owner) ? false : true;
            
            if (!_include_npc)
            {
                with (o_NPC)
                {
                    if (!is_neutral && is_player_enemy)
                    {
                        _include_npc = true;
                        break;
                    }
                }
            }
            
            _target_array = scr_enemy_count_around(range, false, false, true, id, _include_npc);
        }
        
        _target = -4;
        var _size = array_length(_target_array);
        
        if (_size > 1)
        {
            for (var i = 0; i < _size; i++)
            {
                var _enemy = _target_array[i];
                
                if (instance_exists(_enemy) && _enemy.Arcane_Resistance < 100)
                    array_push(_filter_array, _enemy);
            }
            
            if (array_length(_filter_array) > 0)
            {
                _filter_array = array_shuffle(_filter_array);
                _target = _filter_array[0];
            }
            else
            {
                _target_array = array_shuffle(_target_array);
                _target = _target_array[0];
            }
        }
        else if (_size == 1)
        {
            _target = _target_array[0];
        }
        
        if (_target)
        {
            skill = "Mana_Crystal_Bolt";
            target = _target;
            scr_skill_set_value(skill, "Range", range);
            
            if (scr_use_skill_or_not(skill))
            {
                scr_unitRenderHiddenUpdate(id, false);
                
                if (max_target_count == 1)
                    sprite_index = s_ManaCrystal_Crystal_strike;
                else
                    sprite_index = s_ManaCrystal_Crystal_strike_aoe;
                
                scr_audio_play_at(389);
                image_index = 0;
                spr = sprite_index;
                event_user(1);
                
                with (o_mana_crystal_bolt_birth)
                {
                    if (owner == other.id)
                        target_array = (array_length(_filter_array) > 0) ? _filter_array : _target_array;
                }
            }
            else
            {
                max_target_count = 1;
            }
        }
        else
        {
            max_target_count = 1;
        }
    }
}
