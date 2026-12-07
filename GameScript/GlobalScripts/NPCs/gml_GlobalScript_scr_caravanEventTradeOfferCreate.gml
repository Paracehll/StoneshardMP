function scr_caravanEventTradeOfferCreate(arg0, arg1, arg2 = undefined)
{
    static __items_to_key = function(arg0)
    {
        var _item_count = array_length(arg0);
        array_sort(arg0, function(arg0, arg1)
        {
            var _x = object_get_name(arg0[0]);
            var _y = object_get_name(arg1[0]);
            return (_x != _y) ? ((_x < _y) ? -1 : 1) : 0;
        });
        var _str = "";
        
        for (var i = 0; i < _item_count; i++)
        {
            var _item = arg0[i];
            var _object_name = object_get_name(_item[0]);
            var _quantity = string(array_try_get(_item, 1) ?? 1);
            
            if (i != 0)
                _str += ",";
            
            _str += (_object_name + "_x" + _quantity);
        }
        
        return _str;
    };
    
    var _event = global.caravan_event_active;
    
    if (ds_map_empty(_event))
        exit;
    
    var _offers = ds_map_find_value(_event, "offers");
    
    if (__is_undefined(_offers))
    {
        _offers = __dsDebuggerMapCreate();
        ds_map_add_map(_event, "offers", _offers);
    }
    
    var _offer_key = __items_to_key(arg1);
    
    if (ds_map_exists(_offers, _offer_key))
        exit;
    
    var _offer = __dsDebuggerMapCreate();
    ds_map_add_map(_offers, _offer_key, _offer);
    var _items = __dsDebuggerListCreate();
    var _total_price = 0;
    var _item_count = array_length(arg1);
    
    for (var i = 0; i < _item_count; i++)
    {
        var _entry = arg1[i];
        var _object_name = object_get_name(_entry[0]);
        var _quantity = array_try_get(_entry, 1) ?? 1;
        var _key = _object_name + ";" + string(_quantity);
        var _item_name = string_replace(_object_name, "o_inv_", "");
        var _data = ds_map_find_value(global.consum_stat_data, _item_name);
        
        if (__is_undefined(_data))
        {
            assert(false, "Unknown offer item `{0}`", _item_name);
        }
        else
        {
            _total_price += ((ds_map_find_value(_data, "Price") ?? 1) * _quantity);
            ds_list_add(_items, _item_name, _quantity);
        }
    }
    
    var _price = math_round(arg0 * _total_price);
    ds_map_set(_offer, "price", _price);
    ds_map_add_list(_offer, "items", _items);
    
    if (instance_exists(o_dialogue) && is_string(arg2))
        scr_dialogue_set_text_variable(arg2, "price", _price);
}

function scr_caravanEventTradeOfferGetCurrent()
{
    var _event = global.caravan_event_active;
    
    if (ds_map_empty(_event))
        exit;
    
    var _offers = ds_map_find_value(_event, "offers");
    
    if (__is_undefined(_offers) || ds_map_empty(_offers))
        return undefined;
    
    var _key = array_first(ds_map_keys_to_array(_offers));
    
    if (!__is_undefined(_key))
        return ds_map_find_value(_offers, _key);
    
    return undefined;
}

function scr_caravanEventTradeOfferIsAffordable(arg0 = undefined)
{
    var _offer = scr_caravanEventTradeOfferGetCurrent();
    
    if (!__is_undefined(_offer) && ds_map_exists(_offer, "price"))
    {
        var _price = ds_map_find_value(_offer, "price") ?? 0;
        
        if (instance_exists(o_dialogue) && is_string(arg0))
            scr_dialogue_set_text_variable(arg0, "price", _price);
        
        return scr_dialogue_check_money(_price);
    }
    
    return false;
}

function scr_caravanEventTradeOfferPerform()
{
    var _offer = scr_caravanEventTradeOfferGetCurrent();
    
    if (__is_undefined(_offer))
        exit;
    
    var _items = ds_map_find_value(_offer, "items");
    var _price = ds_map_find_value(_offer, "price");
    
    if (__is_undefined(_items) || __is_undefined(_price))
        exit;
    
    var _item_count = ds_list_size(_items);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        for (var i = 0; i < _item_count; i += 2)
        {
            var _item_name = ds_list_find_value(_items, i);
            
            if (!is_string(_item_name))
                continue;
            
            var _item_type = __asset_get_index("o_inv_" + _item_name);
            assert(object_exists(_item_type), "Unknown item type `{0}`", _item_name);
            var _quantity = ds_list_find_value(_items, i + 1) ?? 1;
            
            repeat (_quantity)
                scr_inventory_add_item(_item_type);
        }
    }
    
    scr_dialogue_take_money(_price);
}
