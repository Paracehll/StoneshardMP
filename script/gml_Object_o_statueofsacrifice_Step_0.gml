var event_predicat = false;

if (HP <= 0)
{
    instance_create_depth(draw_x, draw_y, 0, o_statueofsacrifice_destr);
    instance_destroy();
}

image_index = image_number - ((image_number * HP) / max_hp);
image_angle = 0;
diss /= 1.2;
ediss /= 1.2;
