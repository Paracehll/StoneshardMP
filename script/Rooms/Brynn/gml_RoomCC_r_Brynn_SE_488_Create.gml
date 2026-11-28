position_tag = "GwynellsHouse01_01";
target = 381;
is_lock = true;
LVL = 100;
start_depth = -20;
scr_locationRoomEntityGenerateTag(id, "quest");

if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_EnterGuinnelHouse") >= 0)
{
    LVL = 1;
    is_lock = false;
    is_crime_door = false;
}
