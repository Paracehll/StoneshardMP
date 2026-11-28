event_inherited();
name = ds_list_find_value(global.inv_text, 85);
isPhysicalDamage = false;
dmg = 0;
image_speed = 0;
faction_key = "Crawler";
is_spawn = false;

crawler_climbdown = function()
{
    if (is_spawn)
        return false;
    
    var _array = scr_free_tile_array(x, y, 1, true, true, false, false, false);
    
    if (is_array(_array) && array_length(_array))
    {
        is_spawn = true;
        
        with (scr_enemy_create(x + _array[0], y + _array[1], 3406, false))
        {
            scr_audio_play_at(2304);
            scr_skill_set_animation(17063, "crawler_climbdown");
            scr_setside(other.target);
        }
    }
};
