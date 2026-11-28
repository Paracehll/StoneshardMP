ds_map_replace(data, "Damage_Received", 10);
ds_map_replace(data, "Magic_Resistance", -20);
ds_map_replace(data, "Healing_Received", -50);

with (target)
{
    if (subfaction_key == "Undead" || subfaction_key == "Vampire" || subfaction_key == "Spectre")
        HP = 0;
}
