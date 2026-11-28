event_inherited();

if (is_player(target))
{
    if (scr_atr("Intoxication") >= 50)
        scr_random_speech("intoxication");
}
