if (is_player(target) && scr_atr("sexKey") == "Female")
    buff_snd = 2055;

event_inherited();

if (!is_load)
{
    var _pain = -2 * owner.WIL * (2 - (owner.HP / owner.max_hp));
    var _mp = 2 * owner.WIL * (1.5 - (owner.HP / owner.max_hp));
    var _enemy_count = 1;
    var _enemy_array = [];
    duration = math_round((owner.Vitality / 2) * (2 - (owner.HP / owner.max_hp))) + 1;
    
    with (target)
    {
        scr_pain_change(id, _pain);
        scr_restore_mp(id, _mp, scr_actionsLogGetName(other.id));
        scr_guiAnimation_ext(x, y, 1851, 1, 1);
        
        if (is_player())
            _enemy_array = scr_enemy_count_player(VSN, true);
        else
            _enemy_array = scr_enemy_count_around(VSN, false, false, true);
        
        var _length = array_length(_enemy_array);
        
        for (var i = 0; i < _length; i++)
        {
            _enemy_count++;
            
            if (scr_tile_distance_min(_enemy_array[i], id) == 1)
                _enemy_count++;
        }
    }
    
    stage = clamp(_enemy_count, 1, max_stage);
}

event_user(5);
