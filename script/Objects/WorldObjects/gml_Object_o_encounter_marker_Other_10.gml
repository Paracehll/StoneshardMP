var _tileClass = scr_globaltile_get("Class");
var _tileDiscovered = scr_globaltile_get("isOpen");
scr_glmap_openLocation();

if (_tileClass != "RoadCart" && _tileClass != "RoadAltar")
{
    if (open_script != -4)
        open_script();
    
    with (scr_guiCreateSimple(global.guiBaseContainerVisible, 6765))
    {
        text = scr_glmap_getTitle();
        
        if (!_tileDiscovered)
        {
            addTextDraw = true;
            addText = ds_list_find_value(global.other_hover, 58);
            addTextColor = make_color_rgb(249, 232, 124);
        }
    }
}
