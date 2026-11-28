function scr_guiFindBaseParent(arg0)
{
    var _baseParent = -4;
    
    with (arg0)
    {
        if (guiType == 0)
            _baseParent = (guiParent == -4) ? id : guiBaseParent;
        else
            show_error_message("GUI ERROR", "guiFindBaseParent - instance " + object_get_name(object_index) + " isn't container!");
    }
    
    return _baseParent;
}
