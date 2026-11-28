with (o_vampire_archont_beast)
    scr_skill_set_animation(16370, "aIdle");

audio_stop_sound(snd_prologue_boss_phantom_bats_2);

with (o_skill_aoe_zone)
{
    if (main_owner == other.owner)
    {
        instance_destroy();
        
        with (o_phantom_bats_ground)
            instance_destroy();
    }
}
