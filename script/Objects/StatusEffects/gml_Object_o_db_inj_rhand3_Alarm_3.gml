event_inherited();

if (!is_load && is_player(target))
{
    scr_random_speech("mid_deep_wound_hand");
    scr_wound_drop();
}
