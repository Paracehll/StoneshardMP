if (0 || global.playerGridX == -4)
{
    if (global.floor_counter == 1 && instance_exists(o_dungeon_controller))
    {
        if (!scr_dialogue_complete("finalHint"))
        {
            scr_dialogue_complete("finalHint", true);
            scr_hintCreate(50, global.cameraHeight / 2, "final", 1, scr_hint_final, 0, 0, 1);
            scr_quest_complete_until("Escape the Dungeon", "Find the Transition");
        }
    }
}
