function scr_alarm_get_noise_power()
{
    if (!instance_exists(o_player))
        return 0;
    
    var _action = argument[0];
    var _noisePower = 0;
    var _number = 0;
    var _customNumber = false;
    
    if (argument_count >= 2)
    {
        _number = argument[1];
        _customNumber = true;
    }
    
    switch (_action)
    {
        case "turn":
            _noisePower = 4;
            break;
        
        case "hit":
            _noisePower = 6;
            break;
        
        case "block":
            _noisePower = 8;
            break;
        
        case "evade":
            _noisePower = 1;
            break;
        
        case "skill":
            if (_customNumber)
                _noisePower = _number;
            else
                _noisePower = 6;
            
            break;
        
        case "spell":
            if (_customNumber)
                _noisePower = _number;
            else
                _noisePower = 8;
            
            break;
        
        case "door":
            _noisePower = 8;
            break;
        
        case "container":
            _noisePower = 10;
            break;
        
        case "containerLoot":
            _noisePower = 2;
            break;
        
        case "break":
            _noisePower = 4;
            break;
        
        case "destroyStoneEntity":
            _noisePower = 12;
            break;
        
        case "destroyWoodEntity":
            _noisePower = 10;
            break;
        
        case "food":
            _noisePower = 2;
            break;
        
        case "drinks":
            _noisePower = 2;
            break;
        
        case "shout":
            _noisePower = 40;
            break;
        
        case "crowFly":
            _noisePower = 20;
            break;
        
        case "troll":
            _noisePower = 100;
            break;
        
        default:
            _noisePower = string_to_real(argument[0]);
            break;
    }
    
    return math_round(_noisePower);
}
