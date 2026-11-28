event_inherited();
charge = 1;
drop_gui_sound = 1109;
pickup_sound = 1110;
scr_consum_atr(13);
dishes_object = 629;
max_charge = charge;
sec_charge = charge;
draw_charges = false;
bar_color = 4288586520;
Hit_Bonus = 100;
ds_map_set(data, "quality", UnknownEnum.Value_6);
ds_map_set(data, "Colour", make_colour_rgb(130, 72, 188));
can_merge = false;

enum UnknownEnum
{
    Value_6 = 6
}
