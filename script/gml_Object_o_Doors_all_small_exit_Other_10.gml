if (!is_quest)
{
    event_inherited();
}
else
{
    with (o_player)
        scr_random_speech("exitGuinnelHouse", 100, id);
}
