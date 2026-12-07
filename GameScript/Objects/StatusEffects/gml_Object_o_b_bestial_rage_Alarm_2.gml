event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Weapon_Damage", 33);
    ds_map_add(other.data, "Damage_Received", 33);
    ds_map_add(other.data, "Knockback_Chance", 66);
}

with (owner)
    rage_target_effect_id = scr_onUnitEffectCreate(id, 1985, -1, 0, 0, true);
