event_inherited();

repeat (irandom_range(0, -1 + scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1)))
{
    kd = 0;
    check_visible = false;
    event_user(6);
    check_visible = true;
    kd = 24 - (3 * scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1));
}
