if (scr_quest_get_progress("TrollHunt", "TrollHunt_KillTroll") == 1)
{
    with (o_controller)
        is_quest_place = false;
}
else
{
    with (o_controller)
        is_quest_place = true;
}

scr_locationRoomEntityGenerateTag(id, "quest");
