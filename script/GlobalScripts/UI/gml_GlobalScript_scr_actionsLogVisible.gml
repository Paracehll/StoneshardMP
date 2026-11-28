function scr_actionsLogVisible(arg0 = id)
{
    var _visible = false;
    
    with (arg0)
        _visible = visible && !scr_is_cutscene();
    
    return _visible;
}
