var _duration = ds_map_find_value(data, "Effects_Duration");

if (!__is_undefined(_duration))
    scr_effect_update(7247, 5376, _duration);

event_inherited();
