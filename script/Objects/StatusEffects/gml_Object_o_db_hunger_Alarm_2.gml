event_inherited();

if (is_player(target))
{
    if (scr_atr("Hunger") >= 50)
        scr_random_speech("hunger");
}
