function scr_unitRenderVisibleUpdate(arg0, arg1, arg2, arg3, arg4)
{
    with (arg0)
    {
        var _state = visible && !isHidden && scr_isInBoundsSprite(arg1, arg2, arg3, arg4);
        
        if (isVisible != _state)
        {
            isVisible = _state;
            scr_onUnitEffectsVisibleUpdate(id, isVisible);
        }
    }
}
