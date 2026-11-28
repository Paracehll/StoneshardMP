var own = -4;

with (o_inv_weapon_slot)
{
    if (children == other.id)
    {
        if (wound_block)
            own = true;
        
        children = -4;
    }
}

if (!ds_map_find_value(data, "is_cursed") || !equipped || own)
{
    var _id, _is_dialogue_item;
    
    if (instance_exists(o_player))
    {
        var _drop_x = o_player.x;
        var _drop_y = o_player.y;
        _is_dialogue_item = false;
        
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
        
        scr_item_select(false);
        
        with (o_db_crowbar)
            event_user(6);
        
        if (i_index_shift == 1)
            scr_item_helm_toggle_visor(id, false);
        
        with (script_execute(drop_script, _drop_x, _drop_y, 4103))
        {
            _id = id;
            type = other.type;
            is_new = false;
            data = __dsDebuggerMapDestroy(data);
            data = ds_map_clone(other.data);
            scr_item_set_stollen();
            Material = other.Material;
            drop_gui_sound = other.drop_gui_sound;
            var _idname = ds_map_find_value(data, "idName");
            sprite_index = scr_item_get_asset(_idname, "loot_sprite");
            
            if (object_index == o_consument_loot)
                image_index = other.i_index;
            
            i_index = other.i_index;
            is_throw = other.is_throw;
            event_user(1);
            base_price = other.base_price;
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
}
