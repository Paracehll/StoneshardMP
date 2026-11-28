event_inherited();
var _isPlayer = is_player(target);

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Weapon_Damage", -33);
    ds_map_add(other.data, "Hit_Chance", -33);
    ds_map_add(other.data, "Magic_Power", -66);
    ds_map_add(other.data, "FMB", 33);
    ds_map_add(other.data, "Miscast_Chance", 33);
    ds_map_add(other.data, "Pain_Resistance", 75);
    
    if (_isPlayer)
    {
        other.snd_loop = audio_play_sound(snd_bad_trip_loop, 5, 1);
        scr_psy_change("MoraleSituational", -10, "bad_trip");
        
        with (o_state_positive)
            instance_destroy();
    }
}

if (_isPlayer)
{
    if (!is_load && instance_exists(o_pass_skill_adaptability) && o_pass_skill_adaptability.is_open)
        duration -= math_round(duration * 0.5);
    
    with (instance_create_depth(-50, -50, 0, o_badtrip_effect))
        owner = other.id;
}

with (o_db_drugs)
{
    if (target == other.target)
        instance_destroy();
}

with (o_b_drugs)
{
    if (target == other.target)
        instance_destroy();
}
