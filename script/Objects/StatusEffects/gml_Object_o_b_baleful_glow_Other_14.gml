event_inherited();

with (target)
{
    scr_restore_hp(id, 0.09 * max_hp, scr_actionsLogGetName(other.id));
    
    with (scr_guiAnimation(13499, 1, 1, 0))
        scr_set_lt();
    
    scr_audio_play_at(552);
}
