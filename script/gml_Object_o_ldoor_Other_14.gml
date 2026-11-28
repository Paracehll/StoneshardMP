event_inherited();

if (0 || global.playerGridX == -4)
{
    if (scr_quest_get_progress("Escape the Dungeon", "Escape the Cell") == 0)
    {
        scr_quest_complete_until("Escape the Dungeon", "Pick the Lock");
        scr_hintCreate(50, global.cameraHeight / 2, "lockpick", 1, scr_hint_lockpicks, 1);
    }
}
