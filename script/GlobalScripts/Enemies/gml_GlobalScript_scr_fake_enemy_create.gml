function scr_fake_enemy_create(arg0, arg1)
{
    var _enemy = get_mob_by_context();
    var _id = -4;
    
    with (scr_enemy_create(arg0, arg1, _enemy))
    {
        _id = id;
        isFakeMob = true;
        subfaction_key = "Illusion";
        havePenaltyAttack = false;
        blood_ext = false;
        blood_emit = false;
        blood_counter = 0;
        bAvoiding_Trap = 200;
        scr_stateAttack();
        alarm[10] = -1;
        var _id_index = -1;
        var _ai_array_length = array_length(global.animals_ai);
        
        for (var i = 0; i < _ai_array_length; i++)
        {
            if (global.animals_ai[i][0] == subfaction_key)
            {
                _id_index = i;
                break;
            }
        }
        
        if (_id_index >= 0)
        {
            for (var i = 0; i < array_length(global.animals_ai[0]); i++)
            {
                var _mob_name = global.animals_ai[0][i];
                var _ai_number = string_to_real(global.animals_ai[_id_index][i]);
                
                if (_ai_number == 1)
                    combat_array[array_length(combat_array)] = _mob_name;
                else if (_ai_number == 2)
                    threat_array[array_length(threat_array)] = _mob_name;
                else if (_ai_number == 3)
                    flee_array[array_length(flee_array)] = _mob_name;
            }
        }
        
        scr_locationRoomEntityGeneratePresetTag(id, "fake");
    }
    
    return _id;
}
