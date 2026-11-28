event_inherited();
scr_consum_atr(342);
is_execute = false;
ds_map_set(data, "quality", UnknownEnum.Value_7);
ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));

if (object_is_ancestor(object_index, o_inv_slot_parent))
    alarm[11] = shineDelay;

execute = function()
{
    if (scr_chance_value(25))
        scr_effect_create(6059, 100);
};

pickup_sound = 1315;
drop_gui_sound = 1314;

enum UnknownEnum
{
    Value_7 = 7
}
