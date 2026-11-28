function scr_actionsLogBattle(arg0, arg1, arg2, arg3, arg4 = false, arg5 = false, arg6 = -4)
{
    var _attackerName = scr_actionsLogGetName(arg1);
    var _targetName = scr_actionsLogGetName(arg2);
    var _lootName = scr_actionsLogGetName(arg6);
    var _attackType = scr_actionsLogGetAttackType(arg4, arg5);
    var _targetBodypart = scr_actionsLogGetTargetBodypart(arg2);
    var _targetBodypartExists = _targetBodypart != "N/A";
    var _log = "N/A";
    var _replacementsArray = -1;
    
    switch (arg0)
    {
        case "attack":
        case "crit":
        case "fumble":
        case "fumbleDodge":
            if (arg3 > 0)
            {
                if (_targetBodypartExists)
                {
                    _log = arg0;
                    _replacementsArray = [_attackerName, _attackType, _targetName, scr_colorTextStringColorTagApply(arg3, "~w~"), _targetBodypart];
                }
                else
                {
                    _log = arg0 + "Object";
                    _replacementsArray = [_attackerName, _attackType, _targetName, scr_colorTextStringColorTagApply(arg3, "~w~")];
                }
            }
            else
            {
                _log = arg0 + "NoDamage";
                _replacementsArray = [_attackerName, _attackType, _targetName];
            }
            
            break;
        
        case "miss":
        case "evade":
            _log = arg0;
            _replacementsArray = [_attackerName, _attackType, _targetName];
            break;
        
        case "blockFull":
        case "blockFullCrit":
        case "blockFullFumble":
        case "blockFullDodge":
            _log = arg0;
            _replacementsArray = [_attackerName, _attackType, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~")];
            break;
        
        case "blockPart":
        case "blockPartCrit":
        case "blockPartFumble":
        case "blockPartDodge":
            if (_targetBodypartExists)
            {
                _log = arg0;
                _replacementsArray = [_attackerName, _attackType, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~"), scr_colorTextStringColorTagApply(arg3, "~w~"), _targetBodypart];
            }
            else
            {
                _log = arg0 + "Object";
                _replacementsArray = [_attackerName, _attackType, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~"), scr_colorTextStringColorTagApply(arg3, "~w~")];
            }
            
            break;
        
        case "shot":
        case "shotCrit":
        case "shotFumble":
            if (arg3 > 0)
            {
                if (_targetBodypartExists)
                {
                    _log = arg0;
                    _replacementsArray = [_attackerName, _targetName, scr_colorTextStringColorTagApply(arg3, "~w~"), _targetBodypart];
                }
                else
                {
                    _log = arg0 + "Object";
                    _replacementsArray = [_attackerName, _targetName, scr_colorTextStringColorTagApply(arg3, "~w~")];
                }
            }
            else
            {
                _log = arg0 + "NoDamage";
                _replacementsArray = [_attackerName, _targetName];
            }
            
            break;
        
        case "shotMiss":
            _log = arg0;
            _replacementsArray = [_attackerName, _targetName];
            break;
        
        case "shotBlockFull":
        case "shotBlockFullCrit":
        case "shotBlockFullFumble":
            _log = arg0;
            _replacementsArray = [_attackerName, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~")];
            break;
        
        case "shotBlockPart":
        case "shotBlockPartCrit":
        case "shotBlockPartFumble":
            if (_targetBodypartExists)
            {
                _log = arg0;
                _replacementsArray = [_attackerName, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~"), scr_colorTextStringColorTagApply(arg3, "~w~"), _targetBodypart];
            }
            else
            {
                _log = arg0 + "Object";
                _replacementsArray = [_attackerName, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~"), scr_colorTextStringColorTagApply(arg3, "~w~")];
            }
            
            break;
        
        case "throwDamage":
        case "throwCrit":
        case "throwFumble":
            if (arg3 > 0)
            {
                if (_targetBodypartExists)
                {
                    _log = arg0;
                    _replacementsArray = [_lootName, _targetName, scr_colorTextStringColorTagApply(arg3, "~w~"), _targetBodypart];
                }
                else
                {
                    _log = arg0 + "Object";
                    _replacementsArray = [_lootName, _targetName, scr_colorTextStringColorTagApply(arg3, "~w~")];
                }
            }
            else
            {
                _log = arg0 + "NoDamage";
                _replacementsArray = [_lootName, _targetName];
            }
            
            break;
        
        case "throwBlockFull":
        case "throwBlockFullCrit":
        case "throwBlockFullFumble":
            _log = arg0;
            _replacementsArray = [_lootName, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~")];
            break;
        
        case "throwBlockPart":
        case "throwBlockPartCrit":
        case "throwBlockPartFumble":
            if (_targetBodypartExists)
            {
                _log = arg0;
                _replacementsArray = [_lootName, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~"), scr_colorTextStringColorTagApply(arg3, "~w~"), _targetBodypart];
            }
            else
            {
                _log = arg0 + "Object";
                _replacementsArray = [_lootName, _targetName, scr_colorTextStringColorTagApply(_tmpBlockReduction, "~w~"), scr_colorTextStringColorTagApply(arg3, "~w~")];
            }
            
            break;
    }
    
    if (_log != "N/A" && _replacementsArray != -1)
        scr_actionsLog(_log, _replacementsArray);
}
