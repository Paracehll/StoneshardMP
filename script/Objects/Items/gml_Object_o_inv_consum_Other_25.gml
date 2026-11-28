var str_obj = object_get_name(object_index);
var loot = __asset_get_index("o_loot_" + string_replace(str_obj, "o_inv_", ""));
ds_map_replace(data, "charge", charge);
scr_item_select(false);

with (o_db_crowbar)
    event_user(6);

if (instance_exists(o_player))
{
    var _drop_x = o_player.x;
    var _drop_y = o_player.y;
    var _is_dialogue_item = false;
    
    if (!isNormalDropCoordinates)
    {
        _drop_x = drop_x;
        _drop_y = drop_y;
    }
    else
    {
        scr_actionsLogItem("playerDropItems", [scr_actionsLogGetName(5376)], scr_actionsLogGetItemColorTag(scr_loot_color(id)), scr_loot_name(id));
    }
    
    with (o_dialogue)
    {
        if (other.id == item)
            _is_dialogue_item = true;
    }
    
    if (create_loot)
    {
        if (object_exists(loot))
        {
            with (scr_loot_drop(_drop_x, _drop_y, loot))
            {
                data = __dsDebuggerMapDestroy(data);
                data = ds_map_clone(other.data);
                scr_item_set_stollen();
                Material = other.Material;
                image_index = other.i_index;
                i_index = other.i_index;
                drop_gui_sound = other.drop_gui_sound;
                is_new = false;
                
                if (!__is_undefined(other.stack))
                    stack = other.stack;
                
                is_throw = other.is_throw;
                event_user(1);
                other.loot_object = id;
                fireproof = other.fireproof;
                
                if (_is_dialogue_item)
                {
                    with (o_dialogue)
                        item = other.id;
                }
            }
        }
        else
        {
            __show_debug_message(str_obj);
        }
    }
}

scr_item_destroy(id, false);

if (!forced_drop)
    scr_allturn();

owner = -4;
scr_campfire_pot_change();

with (o_craftingMenu)
    event_user(3);
