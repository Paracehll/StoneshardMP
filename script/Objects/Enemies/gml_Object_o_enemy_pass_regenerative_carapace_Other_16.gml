event_inherited();

with (owner)
{
    ArmorDurability += 5;
    
    if (ArmorDurability > 100)
        ArmorDurability = 100;
    
    scr_temp_incr_atr("Magic_Resistance", 0.5 * ArmorDurability, 1, id, id);
    scr_temp_incr_atr("Nature_Resistance", 0.5 * ArmorDurability, 1, id, id);
    scr_temp_incr_atr("Physical_Resistance", 0.25 * ArmorDurability, 1, id, id);
}
