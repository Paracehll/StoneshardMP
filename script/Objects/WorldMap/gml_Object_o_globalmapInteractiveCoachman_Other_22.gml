var _price = coachmanPath.getPrice();
scr_gold_write_off(_price, -4, false);
scr_characterGoldSpend("spentCabs", _price);
var _data = scr_trade_find_item_data(3171, 4499);

if (!__is_undefined(_data))
{
    var _current_stack = ds_map_find_value(_data, "Stack");
    var _new_stack = _current_stack + _price;
    ds_map_replace(_data, "Stack", _new_stack);
}

scr_globalmapCutsceneCartCreate(2, coachmanPath);
coachmanPath = -1;
