event_inherited();

if (attack_result != "block" && attack_result != "miss" && attack_result != "fumbleBlock" && attack_result != "critBlock")
{
    if (stage < max_stage)
        stage++;
    
    event_user(5);
    
    with (target)
    {
        scr_guiAnimation_ext(x, y, 1771, 1, 1, 1, 16777215, 0);
        scr_audio_play_at(1795);
    }
}
