event_inherited();

if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_MoveToCamp") < 0)
{
    if (scr_globaltile_get("VerrenCart"))
        presetName = "r_prce_VerrenCart03";
}
else
{
    presetName = "r_prce_ZickCart";
    scr_locationRoomPresetDelete(scr_locationGenerateTag(), scr_locationRoomGenerateTag(), "r_prce_VerrenCart03");
}
