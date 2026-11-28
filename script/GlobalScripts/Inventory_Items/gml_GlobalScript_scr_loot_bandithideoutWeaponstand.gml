function scr_loot_bandithideoutWeaponstand()
{
    repeat (irandom_range(2, 3))
    {
        with (scr_inventory_add_weapon(choose("Heavy Club", "Brigand Blade", "Hunter Hatchet", "Militia Flail", "Brigand Dagger", "Crude Longsword", "Hunting Bow")))
            scr_inv_atr_set("Duration", irandom_range(35, 75));
    }
}
