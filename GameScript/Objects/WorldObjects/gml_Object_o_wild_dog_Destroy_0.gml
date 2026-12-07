if (is_full_destroy || is_corpse_spawn)
{
    if (default_sprite == 14882)
        hide_type = "o_loot_hide_wilddog02";
    else if (default_sprite == 6341)
        hide_type = "o_loot_hide_wilddog03";
}

event_inherited();
