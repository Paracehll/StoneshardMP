event_inherited();

if (global.floor_counter > 0)
{
    save_counter++;
    
    if (save_counter >= (19 - (2 * scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1))))
    {
        save_counter = 0;
        stage = clamp(stage - 0.13, -13, 0);
        event_user(5);
    }
}
