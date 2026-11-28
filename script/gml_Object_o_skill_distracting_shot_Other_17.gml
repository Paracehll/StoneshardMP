if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", -60 + owner.AGL);
    ds_map_replace(data, "MP_Restoration", owner.Vitality);
    ds_map_replace(data, "EVS", owner.PRC);
    ds_map_replace(data, "Immob_Chance", 40 + owner.STR);
}

event_inherited();

if (!is_enemy_skill && instance_exists(owner) && owner.isSlingman)
    range++;
