event_perform_object(o_abstract_stuff, ev_destroy, 0);

if (HP < 0)
{
    scr_dust_emition(5, 1, 0, 360, x, y);
    
    repeat (random_range(3, 5))
    {
        with (instance_create_depth(x, y, 0, o_boulder_toss_part))
        {
            direction = random(360);
            speed = 2 + random(3);
            sprite_index = __asset_get_index("s_boulder_part" + string(irandom_range(10, 18)));
        }
    }
}
else
{
    instance_create_depth(x, y, 0, o_stonespikes_end);
}
