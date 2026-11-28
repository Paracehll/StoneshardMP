event_inherited();
culling = 2;
stairsUp();
offsetY = 1;

if (room == r_test || (global.floor_counter == 1 && scr_globaltile_dungeon_get("dungeon_modification") == "trapgate" && !scr_globaltile_dungeon_get("cageOpend")))
{
    with (instance_create_depth(x - 26, y - 52, depth, o_entranceCage))
    {
        sprite_index = __asset_get_index(sprite_get_name(other.sprite_index) + "_cage");
        
        if (sprite_index == -1)
        {
            show_error_message("STAIRS CAGE SPRITE ERROR", "Stairs object with sprite " + sprite_get_name(other.sprite_index) + " doesn't have _cage sprite, assigned s_empty!");
            sprite_index = s_empty;
        }
    }
}
