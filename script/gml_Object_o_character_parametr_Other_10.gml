switch (guiInteractiveState)
{
    case 0:
        var _value = ds_list_find_value(o_characterBottomContainer.valuesList, number);
        
        if (_value != "TEXT")
            hoverID = scr_hoverCreate(id, id, 261, [2, 1, 18, 0]);
        
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
