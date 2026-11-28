var _duration = ds_map_find_value(data, "Effects_Duration");

if (!__is_undefined(_duration))
    scr_effect_create(1775, _duration);

event_inherited();
