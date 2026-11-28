event_inherited();

if (instance_exists(owner) && owner.object_index == o_proselyte_anmarrak_tentacle)
{
    var _id = id;
    
    with (owner)
    {
        if (instance_exists(owner) && HP < 1)
        {
            with (owner)
            {
                last_attacker = other.last_attacker;
                scr_pure_damage(_id, id, max_hp * 0.09);
                scr_temp_incr_atr("Damage_Received", 33, -4, id, id);
                var _current_kd = scr_get_value_Dmap("Tentacle_Arm", "KD");
                scr_set_kd("Tentacle_Arm", "KD", max(0, _current_kd + 3), true);
                is_cast_spell = 1;
            }
        }
    }
}
