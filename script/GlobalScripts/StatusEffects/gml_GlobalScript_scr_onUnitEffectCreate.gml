function scr_onUnitEffectCreate(arg0, arg1, arg2, arg3 = 0, arg4 = 0, arg5 = false, arg6 = true)
{
    if (!instance_exists(arg0))
        return -4;
    
    var _effectID = instance_create_depth(-999999, -999999, 0, arg1);
    var _ownerIsPlayer = is_player(arg0);
    
    with (_effectID)
    {
        if (_ownerIsPlayer)
        {
            owner = 5376;
            ownerIsPlayer = true;
        }
        else
        {
            owner = arg0;
            ownerIsPlayer = false;
        }
        
        depthLayer = (arg2 >= 0) ? 1 : 0;
        depthOffset = arg2;
        depthOffsetSign = sign(arg2);
        offsetBaseX = arg3;
        offsetBaseY = arg4;
        hasLight = arg5;
        hasLoop = arg6;
        event_user(15);
    }
    
    scr_onUnitEffectAdd(arg0, _effectID);
    scr_onUnitEffectVisibleUpdate(_effectID, arg0.isVisible);
    scr_onUnitEffectPersistentUpdate(_effectID, _ownerIsPlayer ? true : arg0.persistent);
    scr_onUnitEffectStateUpdate(_effectID, 1);
    return _effectID;
}
