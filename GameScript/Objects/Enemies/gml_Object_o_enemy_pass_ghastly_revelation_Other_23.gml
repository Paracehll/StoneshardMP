event_inherited();
save_counter++;

if (save_counter == 3)
{
    save_counter = 0;
    var _debuff = choose(8800, 952, 539, 2871);
    scr_effect_create(_debuff, 2, target, owner);
    
    with (target)
    {
        scr_audio_play_at(2512);
        scr_guiAnimation(13955);
    }
}
