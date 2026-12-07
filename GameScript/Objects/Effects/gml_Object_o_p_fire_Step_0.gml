tile_grid_marked = false;
event_inherited();

if (!child && image_index > 3.5)
{
    child = instance_create_depth(x + irandom_range(-4, 4), y, 0, o_p_fire_back);
    
    with (child)
        owner = other.id;
}

depth = -y + 5;
lumalpha = lerp(lumalpha, 0.3, 0.1);
alpha = lerp(alpha, 0.2, 0.1);
scr_light_off();
