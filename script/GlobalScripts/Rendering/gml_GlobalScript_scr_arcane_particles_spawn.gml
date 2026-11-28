function scr_arcane_particles_spawn(arg0)
{
    repeat (arg0)
    {
        with (instance_create_depth(x + irandom_range(-6, 6), y + irandom_range(-6, 6), 0, o_arcane_patricle))
        {
            depth = -y - 10;
            speed = irandom_range(2, 6);
            direction = irandom(360);
        }
    }
}
