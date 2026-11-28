var luft = 10;

repeat (20)
{
    with (instance_create_depth(x + 26 + irandom_range(-luft, luft), y + irandom_range(-luft, luft), 0, o_bloodpart))
        speed = 0;
    
    with (instance_create_depth((x - 26) + irandom_range(-luft, luft), y + irandom_range(-luft, luft), 0, o_bloodpart))
        speed = 0;
    
    with (instance_create_depth(x + 26 + irandom_range(-luft, luft), y + 26 + irandom_range(-luft, luft), 0, o_bloodpart))
        speed = 0;
    
    with (instance_create_depth((x - 26) + irandom_range(-luft, luft), (y - 26) + irandom_range(-luft, luft), 0, o_bloodpart))
        speed = 0;
    
    with (instance_create_depth((x - 26) + irandom_range(-luft, luft), y + 26 + irandom_range(-luft, luft), 0, o_bloodpart))
        speed = 0;
    
    with (instance_create_depth(x + 26 + irandom_range(-luft, luft), (y - 26) + irandom_range(-luft, luft), 0, o_bloodpart))
        speed = 0;
    
    with (instance_create_depth(x + irandom_range(-luft, luft), (y - 26) + irandom_range(-luft, luft), 0, o_bloodpart))
        speed = 0;
    
    with (instance_create_depth(x + irandom_range(-luft, luft), y + 26 + irandom_range(-luft, luft), 0, o_bloodpart))
        speed = 0;
}

scr_collision_clear(o_controller.newgrid, x / 26, y / 26);

if (!scr_isInFog(x, y, false))
{
    with (o_player)
        lock_movement = false;
}
