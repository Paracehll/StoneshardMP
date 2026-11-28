event_inherited();
scr_consum_atr(342);
drop_gui_sound = 1114;
pickup_sound = 1113;
is_execute = false;
ds_map_set(data, "quality", UnknownEnum.Value_7);
ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));

if (object_is_ancestor(object_index, o_inv_slot_parent))
    alarm[11] = shineDelay;

ds_map_set(data, "Unholy_Resistance", 30);
check_inventory_data = true;

enum UnknownEnum
{
    Value_7 = 7
}
