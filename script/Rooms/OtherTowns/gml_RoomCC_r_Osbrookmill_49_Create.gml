start_depth = 20;
is_lock = true;
isQuest = true;
LVL = 100;
position_tag = "r_millbarn01inside";
target = 118;
is_crime_door = false;
speech_key = "door_closed";
scr_locationRoomEntityGenerateTag(id, "quest");

if (scr_dialogue_complete("__millers_lost_key_barn_visited"))
    is_lock = false;
