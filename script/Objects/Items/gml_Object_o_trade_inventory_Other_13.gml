if (instance_exists(owner) && variable_instance_exists(owner, "data") && ds_map_find_value_ext(owner.data, "idName", "") == "bounty_shop_contract")
{
    var _shop_contract = owner;
    var _shop_trade = id;
    bounty_shop_closing = true;
    var _shop_gold = 0;
    
    with (o_inv_moneybag_trade)
    {
        if (owner == _shop_trade)
        {
            _shop_gold = ds_map_find_value_ext(data, "Stack", 0);
            scr_item_destroy(id, false);
        }
    }
    
    ds_map_set(_shop_contract.data, "bounty_shop_gold", _shop_gold);
    var _shop_stock = ds_map_find_value(_shop_contract.data, "bounty_shop_stock");
    scr_save_item(_shop_stock, _shop_trade, true, false);
    ds_map_set(_shop_contract.data, "bounty_shop_stock_ready", true);
    _shop_contract.gold = _shop_gold;
    
    with (o_inv_slot)
    {
        image_alpha = 1;
        can_pick = true;
    }
    
    scr_gold_count();
    exit;
}

event_inherited();
var _slot_size = ds_list_size(slot_list);
var _free_slot_count = 0;

for (var i = 0; i < _slot_size; i++)
{
    var _item = ds_list_find_value(slot_list, i);
    
    if (!instance_exists(_item) || _item.owner != id)
        _free_slot_count++;
}

var _item_list;

with (owner)
{
    _item_list = scr_npc_get_global_info("trade_list");
    var _slot_count = scr_npc_get_global_info("item_slots_count");
    scr_npc_set_global_info("item_slots_count", _slot_count + _free_slot_count);
}

scr_save_item(_item_list, id, true, false);

with (o_inv_slot)
{
    image_alpha = 1;
    can_pick = true;
}
