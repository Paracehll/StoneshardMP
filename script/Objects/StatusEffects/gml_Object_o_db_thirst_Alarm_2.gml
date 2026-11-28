event_inherited();

if (is_player(target))
{
    if (scr_atr("Thirsty") >= 50)
        scr_random_speech("thirsty");
}
