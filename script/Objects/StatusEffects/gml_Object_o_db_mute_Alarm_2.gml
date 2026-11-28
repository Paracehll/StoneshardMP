event_inherited();

if (!is_load)
{
    with (target)
        scr_guiAnimation_ext(x, y, 11249);
}

ds_map_replace(data, "MP_Restoration", -50);
ds_map_replace(data, "Abilities_Energy_Cost", 100);
ds_map_replace(data, "Cooldown_Reduction", 100);
ds_map_replace(data, "FMB", 25);
ds_map_replace(data, "Miscast_Chance", 25);

if (instance_exists(owner))
    ds_map_replace(data, "DMG", math_round(10 + (1.5 * owner.WIL)));

shackles = scr_onUnitEffectCreate(target, 1751, -200, 0, 0, true);
