function scr_onUnitEffectsListGet(arg0, arg1)
{
    var _effectsList = -1;
    
    if (instance_exists(arg0))
    {
        with (arg0)
            _effectsList = onUnitEffectsList;
    }
    else
    {
        with (arg1)
        {
            if (ownerIsPlayer)
                _effectsList = global.onPlayerEffectsList;
        }
    }
    
    return _effectsList;
}
