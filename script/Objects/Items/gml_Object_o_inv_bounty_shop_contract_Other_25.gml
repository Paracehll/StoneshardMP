var _id = -4;
var _is_dialogue_item = false;
var _shop_contract_to_drop = id;
var _shop_trade_to_close = -4;

with (o_trade_inventory)
{
    if (owner == _shop_contract_to_drop)
        _shop_trade_to_close = id;
}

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
    
    with (script_execute(drop_script, _drop_x, _drop_y, asset_get_index("o_loot_bounty_shop_contract")))
    {
        _id = id;
        type = other.type;
        is_new = false;
        inv_object = asset_get_index("o_inv_bounty_shop_contract");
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
        var _shop_runtime = asset_get_index("scr_bounty_shop_runtime_init");
        
        if (_shop_runtime != -1)
            script_execute(_shop_runtime, id);
        
        var _shop_ensure = asset_get_index("scr_bounty_shop_item_ensure");
        
        if (_shop_ensure != -1)
            script_execute(_shop_ensure, id);
        
        event_user(1);
        sprite_index = object_get_sprite(object_index);
        image_index = 0;
        i_index = 0;
    }
}

if (instance_exists(_shop_trade_to_close) && instance_exists(_id))
{
    _shop_trade_to_close.owner = _id;
    
    with (_shop_trade_to_close)
        event_user(15);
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
