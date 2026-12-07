var _identified = ds_map_find_value(data, "identified");

if (!__is_undefined(_identified))
    identified = _identified;

event_user(7);
scr_item_crime_pass();
scr_item_delivery_time_pass();
DamageType = ds_map_find_value(data, "DamageType");
var _bounty_equipment_ensure = asset_get_index("scr_bounty_equipment_ensure");

if (_bounty_equipment_ensure != -1)
    script_execute(_bounty_equipment_ensure, id);
