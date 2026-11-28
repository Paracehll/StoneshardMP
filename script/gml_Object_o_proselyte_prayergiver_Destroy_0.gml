if (is_full_destroy && create_unit)
{
    with (scr_enemy_summon(x, y, 2431, __asset_get_index(sprite_get_name(default_sprite) + "_transform"), owner, 1, false, false))
        create_snd = 1622;
    
    corpse_type = 3781;
    blood_emit = false;
    is_full_destroy = false;
}

event_inherited();
