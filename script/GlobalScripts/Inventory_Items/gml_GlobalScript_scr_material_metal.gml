function scr_material_metal()
{
    inside_particles = 5406;
    Slashing_Resistance += 50;
    Piercing_Resistance += 50;
    Blunt_Resistance += 25;
    Rending_Resistance += 75;
    Fire_Resistance += 20;
    Shock_Resistance += 20;
    Poison_Resistance += 200;
    Frost_Resistance -= 33;
    Caustic_Resistance -= 50;
    Unholy_Resistance += 50;
    Sacred_Resistance += 50;
    Psionic_Resistance += 200;
    __dsDebuggerListClear(impact_sound);
    ds_list_add(impact_sound, 1394, 1395, 1396, 1397);
    death_sound = choose(1390, 1391, 1392, 1393);
    Noise_Material = "metal";
}
