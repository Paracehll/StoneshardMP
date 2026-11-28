if (is_open)
{
    if (instance_exists(owner))
    {
        if (owner.MP > (owner.max_mp * 0.5))
        {
            ds_map_replace(data, "Weapon_Damage", 10);
            ds_map_replace(data, "EVS", 10);
            ds_map_replace(data, "Cooldown_Reduction", -10);
        }
        else
        {
            ds_map_replace(data, "Weapon_Damage", 0);
            ds_map_replace(data, "EVS", 0);
            ds_map_replace(data, "Cooldown_Reduction", 0);
        }
    }
}

event_inherited();
