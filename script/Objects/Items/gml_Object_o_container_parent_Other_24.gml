var _ownerID = id;

if (global.getsomeActive)
{
    with (o_gui_UIP_getsome)
    {
        var _is_activate_next = false;
        
        if (scr_inventory_get_right_current() != _ownerID)
        {
            with (o_inv_slot)
            {
                if (owner == _ownerID)
                    _is_activate_next = true;
            }
        }
        
        is_activate = _is_activate_next;
        
        if (is_activate)
        {
            if (!guiVisibility)
            {
                guiVisibility = true;
                scr_guiVisibleUpdate(id, guiVisibility);
            }
        }
        else if (guiVisibility)
        {
            guiVisibility = false;
            scr_guiVisibleUpdate(id, guiVisibility);
        }
    }
}

with (getbutton)
{
    var _is_activate_next = false;
    
    if (scr_inventory_get_right_current() != _ownerID)
    {
        with (o_inv_slot)
        {
            if (owner == _ownerID)
                _is_activate_next = true;
        }
    }
    
    is_activate = _is_activate_next;
    
    if (is_activate)
    {
        if (!guiVisibility)
        {
            guiVisibility = true;
            scr_guiVisibleUpdate(id, guiVisibility);
        }
    }
    else if (guiVisibility)
    {
        guiVisibility = false;
        scr_guiVisibleUpdate(id, guiVisibility);
    }
}
