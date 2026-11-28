if (place_meeting(x, y, o_player) && scr_quest_get_progress("questManticore", "questManticore_KillManticore") <= 0)
{
    with (o_manticorecavedoor)
        event_user(6);
}
