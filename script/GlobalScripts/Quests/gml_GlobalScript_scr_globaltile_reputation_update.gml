function scr_globaltile_reputation_update(arg0, arg1, arg2, arg3, arg4, arg5)
{
    if (variable_global_exists("__smh_scr_globaltile_reputation_update"))
    {
        if (global.__smh_scr_globaltile_reputation_update)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globaltile_reputation_update", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = global.playerGridX;
    
    if (arg2 == undefined)
        arg2 = global.playerGridY;
    
    if (arg3 == undefined)
        arg3 = 0;
    
    if (arg4 == undefined)
        arg4 = 6000;
    
    if (arg5 == undefined)
        arg5 = false;
    
    if (0 || global.playerGridX == -4)
        exit;
    
    var _ownerLocation = scr_glmap_getOwnerLocation(arg1, arg2);
    var _ownerX = _ownerLocation.x;
    var _ownerY = _ownerLocation.y;
    var _reputation = scr_globaltile_reputation_get(_ownerX, _ownerY);
    
    if (_reputation >= arg3 && _reputation <= arg4)
    {
        var _reputationNext = math_round(clamp(_reputation + arg0, arg3, arg4));
        
        if (_reputation != _reputationNext)
        {
            var _tierKey = scr_settlementReputationTierGet(_reputation);
            var _tierKeyNext = scr_settlementReputationTierGet(_reputationNext);
            scr_globaltile_set("reputation", _reputationNext, _ownerX, _ownerY);
            scr_globaltile_modifiers_update(_ownerX, _ownerY);
            
            if (!arg5)
                scr_actionsLogVillageRepUpdate(scr_globaltile_get("Location", _ownerX, _ownerY), _reputation, _reputationNext, _tierKey, _tierKeyNext);
            
            if (_tierKeyNext == "respect")
            {
                var _roomType = scr_globaltile_get("room_type", _ownerX, _ownerY);
                
                switch (_roomType)
                {
                    case "r_Osbrook":
                        scr_steam_achivment("This_Squalid_Hamlet");
                        break;
                    
                    case "r_Mannshire":
                        scr_steam_achivment("In_Vino_Veritas");
                        break;
                    
                    case "r_RottenWillowInn":
                        scr_steam_achivment("Outlaw_Anthems");
                        break;
                    
                    case "r_Denbrie":
                        scr_steam_achivment("Something_Fishy");
                        break;
                }
            }
        }
    }
}
