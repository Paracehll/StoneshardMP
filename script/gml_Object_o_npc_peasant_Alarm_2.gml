var spr = sprite_get_name(sprite_index);
jailed_spr = __asset_get_index(spr + "_jailed");
event_inherited();

if (array_length(working_array) > 0)
    target = working_array[0];
