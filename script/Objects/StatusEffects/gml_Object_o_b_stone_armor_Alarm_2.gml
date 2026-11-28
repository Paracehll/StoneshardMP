event_inherited();
duration = scr_stone_armor_get_duration() + (1 * is_player(target));

if (is_crit)
    duration *= max(1, owner.Miracle_Power / 100);

duration = math_round(duration);

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Magic_Resistance", 15);
    ds_map_add(other.data, "Physical_Resistance", 15);
    ds_map_add(other.data, "Nature_Resistance", 25);
    ds_map_add(other.data, "Bleeding_Resistance", 20);
    ds_map_add(other.data, "Knockback_Resistance", 20);
    ds_map_add(other.data, "Stun_Resistance", 20);
    ds_map_add(other.data, "Swimming_Cost", 50);
}

effect_id = scr_onUnitEffectCreate(target, 5884, -52, 0, 0, true);
