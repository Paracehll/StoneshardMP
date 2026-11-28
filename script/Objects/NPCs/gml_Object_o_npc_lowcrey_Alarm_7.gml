event_inherited();

if (scr_quest_get_active("questManticore") && room == r_lowcreyRoom)
{
    if (scr_quest_get_progress("questManticore", "questManticore_ElixirWait") < 0)
        scr_dialogue_start();
}
