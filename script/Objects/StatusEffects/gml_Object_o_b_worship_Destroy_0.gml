event_inherited();

with (target)
{
    if (other.duration <= 0)
    {
        Unbreakable = true;
        create_unit = true;
        scr_animation_blocker_create();
    }
    
    audio_stop_sound(idle_sound);
}
