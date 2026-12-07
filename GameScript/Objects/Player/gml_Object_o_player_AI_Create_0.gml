turn_delay_max = 2;
turn_delay = 0;
player_dir = 0;

with (o_player)
{
    combat_array = [];
    threat_array = [];
    flee_array = [];
    var _id_index = 0;
    var _ai_array_length = array_length(global.animals_ai);
    
    for (var i = 0; i < _ai_array_length; i++)
    {
        if (global.animals_ai[i][0] == "Neutral")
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
}
