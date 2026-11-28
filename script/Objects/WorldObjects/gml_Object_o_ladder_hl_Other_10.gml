if (room == r_Toolshop_cellar && scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_KillGhoul") != 1)
{
    scr_random_speech("door_barred", 100, 5376, true);
    exit;
}

event_inherited();
