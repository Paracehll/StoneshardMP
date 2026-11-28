if (!is_player(target))
    buff_snd = 1239;

event_inherited();

if (is_player(target))
    scr_psy_change("MoraleSituational", -2, "db_stun");

with (target)
{
    var _daze = scr_instance_exists_in_list(5920);
    var _dur = 0;
    
    with (_daze)
    {
        _dur = 0.5 * duration;
        instance_destroy();
    }
    
    other.duration += round(_dur);
    diss = 200;
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "EVS", -200);
    ds_map_add(other.data, "CTA", -100);
    ds_map_add(other.data, "PRR", -100);
    ds_map_add(other.data, "Psionic_Resistance", -50);
    ds_map_add(other.data, "Stun_Resistance", 200);
    ds_map_add(other.data, "Swimming_Cost", 50);
    ds_map_replace(other.data, "Block_Recovery", -100);
    scr_enemy_toggle_flight(false);
    Stun_Immunity = true;
}

duration = min(duration, 2);
scr_morale_debuff(5, target, id);

if (!is_load)
{
    scr_characterBuffReceived("stun");
    
    if (is_player(target))
        scr_random_speech("debuffDaze");
}

effect_id = scr_onUnitEffectCreate(target, 326, -200);
