event_inherited();
scr_consum_atr("moneybagbank");
stack = 0;
stack_limit = 6000;
draw_stack_shift = 43;
cells_x_size = 5;
cells_y_size = 12;
container_type = 9682;
contentType = 4770;
can_merge = true;
ds_map_set(data, "quality", UnknownEnum.Value_6);
ds_map_set(data, "Colour", make_colour_rgb(130, 72, 188));

enum UnknownEnum
{
    Value_6 = 6
}
