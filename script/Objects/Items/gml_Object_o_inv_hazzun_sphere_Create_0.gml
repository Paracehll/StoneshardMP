event_inherited();
scr_consum_atr(342);
is_execute = false;
ds_map_set(data, "quality", UnknownEnum.Value_7);
ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));

if (object_is_ancestor(object_index, o_inv_slot_parent))
    alarm[11] = shineDelay;

pickup_sound = 1002;
drop_gui_sound = 1003;

enum UnknownEnum
{
    Value_7 = 7
}
