event_inherited();

if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_MoveToCamp") < 0)
{
    if (scr_globaltile_get("VerrenCart"))
    {
        presetName = "r_prce_VerrenCart01";
        offsetX = 8;
        offsetY = 0;
    }
}
else
{
    presetName = "r_prce_ZickCart";
    var _locationTag = scr_locationGenerateTag();
    var _roomTag = scr_locationRoomGenerateTag();
    scr_locationRoomPresetDelete(_locationTag, _roomTag, "r_prce_VerrenCart01");
    scr_locationRoomPresetDelete(_locationTag, _roomTag, "r_prce_VerrenCart02");
}
