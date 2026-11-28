if (is_full_destroy || is_corpse_spawn)
{
    if (default_sprite == 8201)
        hide_type = "o_loot_hide_wardog02";
    else if (default_sprite == 8206)
        hide_type = "o_loot_hide_wardog03";
}

event_inherited();
