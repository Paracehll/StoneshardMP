if (instance_exists(owner))
{
    ds_map_replace(data, "Bleeding_Chance", 2 * owner.AGL);
    ds_map_replace(data, "Life_Steal", owner.VIT);
}

event_inherited();
