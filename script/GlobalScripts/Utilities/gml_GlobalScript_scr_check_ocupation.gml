function scr_check_ocupation(arg0, arg1)
{
    if (arg0 == arg1 || string_length(arg0) == 0)
        return true;
    
    var _count = string_count(", ", arg0);
    
    if (_count > 0)
    {
        while (_count >= 0)
        {
            var _occupation_type = string_extract(arg0, ", ", _count);
            
            if (_occupation_type == arg1)
                return true;
            
            _count--;
        }
    }
    
    return false;
}

function scr_check_settlement(arg0, arg1)
{
    if (arg0 == arg1 || string_length(arg0) == 0)
        return true;
    
    var _count = string_count(", ", arg0);
    
    if (_count > 0)
    {
        while (_count >= 0)
        {
            var _town_type = string_extract(arg0, ", ", _count);
            
            if (_town_type == arg1)
                return true;
            
            _count--;
        }
    }
    
    return false;
}

function scr_check_faction(arg0, arg1)
{
    if (arg0 == arg1 || arg1 == "Unit" || string_length(arg0) == 0)
        return true;
    
    var _count = string_count(", ", arg0);
    
    if (_count > 0)
    {
        while (_count >= 0)
        {
            var _faction_type = string_extract(arg0, ", ", _count);
            
            if (_faction_type == arg1)
                return true;
            
            _count--;
        }
    }
    
    return false;
}

function scr_npc_lines_check_player_type(arg0)
{
    if (string_length(arg0) == 0)
        return true;
    
    var _name = string_lower(scr_atr("nameKey"));
    var _race = string_lower(scr_atr("raceKey"));
    
    if (_name == arg0 || _race == arg0)
        return true;
    
    var _count = string_count(", ", arg0);
    
    if (_count > 0)
    {
        while (_count >= 0)
        {
            var _player_type = string_extract(arg0, ", ", _count);
            
            if (_player_type == _name || _player_type == _race)
                return true;
            
            _count--;
        }
    }
    
    return false;
}
