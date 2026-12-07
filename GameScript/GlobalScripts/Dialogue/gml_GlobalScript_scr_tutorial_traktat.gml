function scr_tutorial_traktat()
{
    scr_camera_reset();
    scr_quest_complete_until("Escape the Dungeon", "Pick Up the Treatise");
    return true;
}
