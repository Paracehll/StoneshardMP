if (checkbox != -4)
{
    var _showHintsPrevious = global.show_hints;
    
    with (checkbox)
        event_user(1);
    
    if (global.show_hints != _showHintsPrevious)
    {
        ini_open("settings.ini");
        ini_write_real("main", "show hints", global.show_hints);
        ini_close();
    }
}

instance_destroy();
