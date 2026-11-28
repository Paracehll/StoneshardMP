dialog_id = "prologue_verren_12";
time_to_end = 80;

if (!scr_locationRoomHasSaveData(scr_locationGenerateTag(), scr_locationRoomGenerateTag()))
    scr_cutscene_start();
