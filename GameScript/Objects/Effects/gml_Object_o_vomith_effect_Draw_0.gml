if (targetVisible)
{
    if (instance_exists(target))
        image_xscale = target.image_xscale;
    
    draw_self();
    
    if (scr_chance_value(20))
        instance_create_depth(x + irandom_range(-6, 6), y + 5 + irandom_range(-4, 4), 0, o_vomithpice);
}
