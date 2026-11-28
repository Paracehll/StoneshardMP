event_inherited();
charge = 1;
drop_gui_sound = 1109;
pickup_sound = 1110;
dishes_object = 2891;
sec_charge = charge;
max_charge = charge;
ds_map_set(data, "quality", UnknownEnum.Value_7);
ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));
scr_consum_atr(1);

enum UnknownEnum
{
    Value_7 = 7
}
