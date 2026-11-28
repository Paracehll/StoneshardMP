event_inherited();

if (!is_load)
{
    with (owner)
        scr_guiAnimation_ext(x, y, 1050, 1, 1);
}

ds_map_add(data, "Damage_Received", -50);
ds_map_add(data, "Bleeding_Resistance", 50);
ds_map_add(data, "Knockback_Resistance", 50);
ds_map_add(data, "Stun_Resistance", 50);
ds_map_add(data, "Crit_Avoid", 50);
