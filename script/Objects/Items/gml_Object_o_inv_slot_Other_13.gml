switch (guiInteractiveState)
{
    case 0:
        inmouse = true;
        event_perform(ev_step, ev_step_normal);
        var _hoverPlacementsArray = -4;
        var _hoverDepthOffset = 0;
        var _hoverComparisonPlacementsArray = -4;
        var _hoverComparisonDepthOffset = 0;
        hoverComparisonID = scr_hoverDestroy(hoverComparisonID, false);
        hoverComparisonIndex = -1;
        
        with (owner)
        {
            switch (object_index)
            {
                case o_craftingFoodMenu:
                case o_craftingConsumsMenu:
                case o_trade_inventory:
                case o_stash_inventory_left:
                case o_container:
                case o_container_quiver:
                case o_container_sling_ammo:
                case o_container_backpack:
                case o_container_scrollcase:
                case o_container_gold:
                case o_container_gold_BankPurse:
                    _hoverPlacementsArray = [2, 1, 5, 0, 0, 1, -5, 0];
                    _hoverComparisonPlacementsArray = [2, 1, -3, 0, 0, 1, -(other.sprite_width + 8), 0];
                    _hoverDepthOffset = -1;
                    break;
                
                default:
                    _hoverPlacementsArray = [0, 1, -5, 0, 2, 1, 5, 0];
                    _hoverComparisonPlacementsArray = [0, 1, 1, 0, 2, 1, other.sprite_width + 8, 0];
                    _hoverComparisonDepthOffset = -1;
                    break;
            }
        }
        
        if (ds_map_find_value_ext(data, "identified", true))
        {
            if (object_index == o_inv_slot)
            {
                var _comparisonID = scr_hoverWeaponGetComparisonID(id);
                hoverID = scr_hoverCreate(id, id, 9314, _hoverPlacementsArray);
                scr_hoverTierUpdate(hoverID, Tier);
                
                if (_comparisonID)
                {
                    with (_comparisonID)
                        event_perform(ev_step, ev_step_normal);
                    
                    hoverComparisonID = scr_hoverCreate(hoverID, _comparisonID, 9314, _hoverComparisonPlacementsArray, _hoverComparisonDepthOffset, 1);
                    var _hoverID = hoverID;
                    
                    with (hoverComparisonID)
                    {
                        with (contentRender)
                            comped = _hoverID.contentRender;
                    }
                    
                    scr_hoverTierUpdate(hoverComparisonID, _comparisonID.Tier);
                    scr_hoverHeaderUpdate(hoverComparisonID, ds_list_find_value(global.weap_param_text, 3));
                }
            }
            else if (object_index == o_inv_bottle)
            {
                hoverID = scr_hoverCreate(id, id, 1446, _hoverPlacementsArray, _hoverDepthOffset);
            }
            else
            {
                hoverID = scr_hoverCreate(id, id, 4797, _hoverPlacementsArray, _hoverDepthOffset);
            }
        }
        else
        {
            hoverID = scr_hoverCreate(id, id, 1316, _hoverPlacementsArray, _hoverDepthOffset);
        }
        
        break;
    
    case 1:
        inmouse = false;
        hoverID = scr_hoverDestroy(hoverID);
        hoverComparisonID = scr_hoverDestroy(hoverComparisonID);
        hoverComparisonIndex = -1;
        break;
    
    case 2:
        event_perform(ev_step, ev_step_normal);
        event_perform(ev_mouse, ev_left_press);
        
        if (select)
        {
            hoverID = scr_hoverDestroy(hoverID, false);
            hoverComparisonID = scr_hoverDestroy(hoverComparisonID, false);
            hoverComparisonIndex = -1;
        }
        
        break;
    
    case 5:
        event_perform(ev_mouse, ev_right_press);
        break;
    
    case 37:
        if (select)
        {
        }
        
        break;
}
