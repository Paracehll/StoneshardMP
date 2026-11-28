function scr_everyMinuteQuestTriggers()
{
    if (scr_dialogue_complete("brynnHuntIntro01") && !scr_quest_get_complete("BrynnBoarHunt"))
        scr_npc_lines_brynn_hunt_countdown_check();
}
