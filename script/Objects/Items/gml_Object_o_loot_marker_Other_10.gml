event_inherited();

if (scr_chance_value(chance))
{
    if (loot != -4 || category != "")
    {
        var _x = x;
        var _y = y;
        var _tableCollision = -4;
        
        with (c_table)
        {
            if (point_in_rectangle(_x, _y, bbox_left, bbox_top, bbox_right, bbox_bottom))
            {
                _tableCollision = id;
                break;
            }
        }
        
        if (_tableCollision != -4)
            depthshift = _tableCollision.depth - 1;
        
        var _item = -4;
        
        if (isWeapon)
        {
            if (category != "")
                loot = scr_find_weapon(category, tags, [tierMin, tierMax]);
            
            if (loot != -4)
            {
                _item = scr_weapon_loot(loot, x, y, 100, quality, type, tag, presetTag);
                
                with (_item)
                    scr_inv_atr_set("Duration", other.duration);
            }
        }
        else
        {
            if (category != "")
                loot = scr_inventory_add_consum_category(category, tags, true, [tierMin, tierMax], true, true, false);
            
            if (loot >= 0)
            {
                var _item_id = object_get_name(loot);
                _item_id = string_replace(_item_id, "o_loot_", "");
                
                if (type == "static" || !scr_consum_check_drop_once(_item_id))
                    _item = scr_loot(loot, x, y, 100, true, type, tag, presetTag);
            }
        }
        
        with (_item)
        {
            if (other.hasOwner)
                scr_inv_atr_set("HasOwner", UnknownEnum.Value_1);
            
            depthshift = other.depthshift;
            update_depth = _tableCollision == -4;
            ds_map_delete(data, "Timestamp");
            x = other.x;
            y = other.y;
            image_angle = other.image_angle;
            event_user(2);
        }
        
        array_push(entitiesIDsArray, _item);
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
