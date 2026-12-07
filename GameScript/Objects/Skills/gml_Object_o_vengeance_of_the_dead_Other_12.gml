event_inherited();

with (o_manticore)
{
    scr_skill_set_animation(11545, "aIdle");
    audio_stop_sound(snd_manticore_vengeanceofthedead_loop);
}

with (o_vengeance_of_the_dead_grounds)
    instance_destroy();
