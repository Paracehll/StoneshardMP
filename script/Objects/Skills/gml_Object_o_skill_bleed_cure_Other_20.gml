event_inherited();

with (o_character_skeleton_progressbar)
{
    if (!scr_instance_exists_in_list(__asset_get_index("o_db_bleed_" + keyMap), o_player.buffs))
        disabled = true;
}
