function scr_tutorial_lok_loot()
{
    scr_quest_next_target("Escape the Dungeon");
    scr_hintCreate(20, global.cameraHeight / 2, "search", 1, -4, 1, 0, 1);
    return true;
}
