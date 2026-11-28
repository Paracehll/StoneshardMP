function scr_timeEveryMinuteTrigger()
{
    scr_weatherEveryMinuteUpdate();
    scr_smokeEveryMinuteUpdate();
    
    if (!(0 || global.playerGridX == -4))
        scr_everyMinuteQuestTriggers();
}
