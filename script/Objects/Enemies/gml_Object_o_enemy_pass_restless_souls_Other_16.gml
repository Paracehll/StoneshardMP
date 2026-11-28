event_inherited();

if (instance_exists(owner))
{
    if (kd)
    {
        kd--;
    }
    else if (save_counter < 3)
    {
        if ((instance_exists(o_player) && scr_enemy_vision_check(5376, owner)) || !check_visible)
        {
            kd = 24 - (3 * scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1));
            scr_enemy_spawn_wraith(-4, owner);
            owner.image_xscale = 1;
            save_counter++;
        }
    }
}
