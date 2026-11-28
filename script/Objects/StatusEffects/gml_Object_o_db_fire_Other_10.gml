Fire_Damage = ds_map_find_value(data, "Fire_Damage_Self");
scr_damage_with_calc(target, true, 50, id, true);

with (target)
    scr_audio_play_at(1781);

if (is_player(target))
{
    with (o_inv_slot)
    {
        if (equipped && !fireproof)
        {
            if (Material == "cloth" || Material == "wood" || Material == "leather")
                scr_duration_decrese_simple(0.5, id);
        }
    }
}

event_inherited();
