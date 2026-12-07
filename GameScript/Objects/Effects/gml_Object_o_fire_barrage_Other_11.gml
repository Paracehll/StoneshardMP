with (o_pass_skill_excess_heat)
{
    target = other.target;
    event_user(3);
}

if (instance_exists(target))
{
    if (target.object_index == o_attacked_target)
        scr_create_fire_on_tile(x, y, owner);
    
    var _dir = direction;
    
    with (scr_skill_create_impact(target.x + irandom_range(6, -6), target.y + irandom_range(6, -6), choose(1276, 11150, 1276, 1276)))
    {
        image_angle = random_range(-10, 10);
        
        if (scr_chance_value(90))
            instance_create_depth((x - 13) + irandom_range(-2, 2), (y - 13) + random_range(-2, 2), 0, o_burning_decails);
        
        blend = 4279667175;
        
        if (other.play_impact)
            scr_audio_play_at(choose(1978, 1979, 1980));
        
        repeat (2 + random(2))
        {
            with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_firemagick_paricle))
            {
                speed = 4 + random(4);
                direction = _dir + random_range(-15, 15);
            }
        }
    }
}
else
{
    instance_destroy();
}
