var _id = -4;
var _is_dialogue_item = false;

if (instance_exists(o_player))
{
    var _drop_x = o_player.x;
    var _drop_y = o_player.y;
    
    if (variable_instance_exists(id, "isNormalDropCoordinates") && !isNormalDropCoordinates)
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
    
    scr_item_select(false);
    
    with (script_execute(drop_script, _drop_x, _drop_y, asset_get_index("o_loot_recipe_bounty_basket_recipe")))
    {
        _id = id;
        type = other.type;
        is_new = false;
        inv_object = asset_get_index("o_inv_recipe_bounty_basket_recipe");
        data = __dsDebuggerMapDestroy(data);
        data = ds_map_clone(other.data);
        scr_item_set_stollen();
        Material = other.Material;
        drop_gui_sound = other.drop_gui_sound;
        i_index = other.i_index;
        is_throw = other.is_throw;
        base_price = other.base_price;
        mid_text = other.mid_text;
        desc = other.desc;
        
        if (global.language == 3)
            name = "随机寻宝背包图纸";
        else
            name = "Random Treasure Backpack Schematic";
        
        ds_map_replace(data, "Name", name);
        event_user(1);
        sprite_index = object_get_sprite(object_index);
        image_index = 0;
        i_index = 0;
    }
}

scr_item_destroy(id, false);
loot_object = _id;

if (_is_dialogue_item)
{
    with (o_dialogue)
        item = _id;
}

if (!forced_drop)
    scr_allturn();
