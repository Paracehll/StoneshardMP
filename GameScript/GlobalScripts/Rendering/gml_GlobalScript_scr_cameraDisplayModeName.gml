function scr_cameraDisplayModeName(arg0)
{
    var _name = "N/A";
    
    switch (arg0)
    {
        case "windowed":
            _name = ds_list_find_value(global.button_hover, 121);
            break;
        
        case "borderless":
            _name = ds_list_find_value(global.button_hover, 122);
            break;
        
        case "fullscreenBorderless":
            _name = ds_list_find_value(global.button_hover, 123);
            break;
        
        case "fullscreenExclusive":
            _name = ds_list_find_value(global.button_hover, 124);
            break;
    }
    
    return _name;
}
