event_inherited();

if (variable_global_exists("extra_back_slot_id") && id == global.extra_back_slot_id)
{
    var _open = global.extra_slot_open;
    var _ebsBpf = 17249;
    
    if (_ebsBpf >= 0)
    {
        sprite_index = _ebsBpf;
        bgs = _ebsBpf;
        
        if (variable_instance_exists(id, "s_index"))
            s_index = _ebsBpf;
    }
    
    is_lock = !_open;
    scr_guiVisibleUpdate(id, _open);
    
    if (children != -4 && instance_exists(children))
    {
        if (_open)
        {
            with (children)
                scr_guiInteractiveEventUpdate(id, 3);
        }
        else
        {
            with (children)
            {
                scr_guiInteractiveEventUpdate(id, -4);
                inmouse = false;
                
                if (variable_instance_exists(id, "hoverID") && hoverID != -4 && instance_exists(hoverID))
                    hoverID = scr_hoverDestroy(hoverID, false);
                
                if (variable_instance_exists(id, "hoverComparisonID") && hoverComparisonID != -4 && instance_exists(hoverComparisonID))
                    hoverComparisonID = scr_hoverDestroy(hoverComparisonID, false);
            }
        }
    }
    
    if (_open)
    {
        image_xscale = 1;
        image_yscale = 1;
        image_alpha = 1;
    }
    else
    {
        image_xscale = 0;
        image_yscale = 0;
        image_alpha = 0;
    }
}
