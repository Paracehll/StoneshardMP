position_tag = "RC_GravediggersHouse_inside";
target = 1051;

if (scr_quest_get_progress("BlackTablet", "BlackTablet_Kill") != -1 && scr_quest_get_started("BlackTablet"))
{
    is_lock = false;
    always_open = true;
}
else
{
    is_lock = true;
    always_open = false;
    LVL = 100;
    isQuest = true;
}
