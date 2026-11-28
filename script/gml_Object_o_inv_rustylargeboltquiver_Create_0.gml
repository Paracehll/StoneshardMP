event_inherited();
ds_map_set(data, "quality", UnknownEnum.Value_6);
ds_map_set(data, "Colour", make_colour_rgb(130, 72, 188));
container_sprite = 17523;
button_shift = 81;
draw_stack_shift = 43;
cells_x_size = 6;
cells_y_size = 2;
scr_consum_attribute_simple_add("Skills_Energy_Cost", -5);

enum UnknownEnum
{
    Value_6 = 6
}
