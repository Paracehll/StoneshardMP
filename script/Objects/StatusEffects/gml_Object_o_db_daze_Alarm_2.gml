if (!is_player(target))
    buff_snd = 1239;

event_inherited();

if (is_player(target))
    scr_psy_change("MoraleSituational", -1, "db_daze");

with (target)
{
    diss = 200;
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Knockback_Resistance", -25);
    ds_map_add(other.data, "Stun_Resistance", -25);
    ds_map_add(other.data, "FMB", 10);
    ds_map_add(other.data, "Hit_Chance", -10);
    ds_map_add(other.data, "Swimming_Cost", 1);
}

duration = min(duration, max_duration);

if (!is_load)
{
    scr_characterBuffReceived("daze");
    
    if (is_player(target))
        scr_random_speech("debuffDaze");
}

scr_morale_debuff(5, target, id);
effect_id = scr_onUnitEffectCreate(target, 2853, -200);
