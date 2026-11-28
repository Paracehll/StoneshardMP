global.__psy_is_active = true;
global.__psy_sanity_life_trade_npc = [104, 578, 800, 5662];

function scr_psy_cd_get_key(arg0)
{
    return arg0 + "CD";
}

function scr_psy_delay_get_key(arg0)
{
    return arg0 + "Delay";
}

function scr_psy_state_get_object(arg0)
{
    switch (arg0)
    {
        case "SecondWind":
            return 6158;
            break;
        
        case "Heroism":
            return 6157;
            break;
        
        case "Optimism":
            return 6156;
            break;
        
        case "DeathWish":
            return 6164;
            break;
        
        case "Frenzy":
            return 6163;
            break;
        
        case "Megalomania":
            return 6160;
            break;
        
        case "Panic":
            return 6168;
            break;
        
        case "Anxiety":
            return 6166;
            break;
        
        case "Pessimism":
            return 6167;
            break;
        
        case "Catharsis":
            return 6159;
            break;
        
        case "Irrationality":
            return 6161;
            break;
        
        case "Paranoia":
            return 6165;
            break;
    }
    
    return 6158;
}

function scr_psy_state_get_trigger(arg0)
{
    switch (arg0)
    {
        case "SecondWind":
            return "TrigLowHP";
            break;
        
        case "Heroism":
            return "TrigHighHP";
            break;
        
        case "Optimism":
            return "TrigNoEnemies";
            break;
        
        case "DeathWish":
            return "TrigLowHP";
            break;
        
        case "Frenzy":
            return "TrigHighHP";
            break;
        
        case "Megalomania":
            return "TrigNoEnemies";
            break;
        
        case "Panic":
            return "TrigLowHP";
            break;
        
        case "Anxiety":
            return "TrigHighHP";
            break;
        
        case "Pessimism":
            return "TrigNoEnemies";
            break;
        
        case "Catharsis":
            return "TrigLowHP";
            break;
        
        case "Irrationality":
            return "TrigHighHP";
            break;
        
        case "Paranoia":
            return "TrigNoEnemies";
            break;
    }
    
    return "TrigLowHP";
}

function scr_psy_effect_possible(arg0)
{
    var _morale = scr_psy_get("Morale");
    var _sanity = scr_psy_get("Sanity");
    var _morale_prevails = _morale >= 50;
    var _sanity_prevails = _sanity >= 50;
    
    if (_morale_prevails && _sanity_prevails)
    {
        switch (arg0)
        {
            case "SecondWind":
            case "Heroism":
            case "Optimism":
                return true;
                break;
        }
        
        return false;
    }
    
    if (_morale_prevails && !_sanity_prevails)
    {
        switch (arg0)
        {
            case "DeathWish":
            case "Frenzy":
            case "Megalomania":
                return true;
                break;
        }
        
        return false;
    }
    
    if (!_morale_prevails && _sanity_prevails)
    {
        switch (arg0)
        {
            case "Panic":
            case "Anxiety":
            case "Pessimism":
                return true;
                break;
        }
        
        return false;
    }
    
    if (!_morale_prevails && !_sanity_prevails)
    {
        switch (arg0)
        {
            case "Catharsis":
            case "Irrationality":
            case "Paranoia":
                return true;
                break;
        }
        
        return false;
    }
    
    return false;
}
