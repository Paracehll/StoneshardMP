if (is_full_destroy || is_corpse_spawn)
{
    if (default_sprite == 8176)
        hide_type = "o_loot_hide_horse03";
    else if (default_sprite == 8170)
        hide_type = "o_loot_hide_horse01";
}

event_inherited();
