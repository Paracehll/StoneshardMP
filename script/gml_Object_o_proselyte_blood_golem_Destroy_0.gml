corpse_image_index = 0;
event_inherited();

if (is_full_destroy)
{
    with (corpse)
    {
        can_resurrect = false;
        instance_destroy(bloodRender);
    }
    
    with (o_sign_of_darkness_summoning)
    {
        if (callerId == other.callerId)
            CheckGolemOwner(other.id);
    }
    
    repeat (9 + random(17))
    {
        with (instance_create_depth(x, y, 0, o_corpsepice))
        {
            direction = random(360);
            speed = 6 + random(10);
        }
    }
}
