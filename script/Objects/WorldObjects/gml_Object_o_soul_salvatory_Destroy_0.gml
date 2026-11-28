instance_destroy(light);
instance_destroy(soulAnimation);
audio_stop_sound(snd);

if (is_full_destroy)
{
    repeat (random_range(4, 7))
    {
        with (instance_create_depth(x, y, 0, o_soul_paricle))
        {
            speed = random_range(4, 7);
            direction = random_range(60, 120);
        }
    }
}

event_inherited();
scr_collision_add(o_controller.newgrid, x div 26, y div 26);

if (is_full_destroy || is_corpse_spawn)
{
    with (corpse)
    {
        sprite_index = s_soul_salvatory_dead;
        depthShift = 40;
        image_speed = 1;
        isAnimationLoop = false;
        isAnimationDisableLt = true;
        scr_set_lt();
        delete_collision = false;
    }
}
