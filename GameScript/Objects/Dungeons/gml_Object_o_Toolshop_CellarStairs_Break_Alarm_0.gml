var _trigger_frame = 20;
var _animation_speed = 0.3;
alarm[1] = _trigger_frame / _animation_speed;

if (scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_Descend") == 0)
{
    scr_quest_set_progress("BrynnBoarHunt", "BrynnBoarHunt_Descend", 1);
    scr_quest_set_progress("BrynnBoarHunt", "BrynnBoarHunt_FindBoar", 0);
}

scr_cutscene_start();
