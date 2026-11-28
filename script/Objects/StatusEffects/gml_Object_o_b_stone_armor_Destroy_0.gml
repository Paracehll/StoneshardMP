event_inherited();

if (instance_exists(owner))
{
    Blunt_Damage = (6 * (owner.Magic_Power + owner.Geomantic_Power)) / 100;
    Arcane_Damage = (6 * (owner.Magic_Power + owner.Geomantic_Power)) / 100;
    
    if (attack_count)
    {
        Blunt_Damage = min(((6 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) + (((6 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) * attack_count), 3 * owner.WIL);
        Arcane_Damage = min(((6 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) + (((6 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) * attack_count), 3 * owner.WIL);
    }
    
    if (Blunt_Damage > 0 || Arcane_Damage > 0)
    {
        var _length = 0;
        var _target_array;
        
        with (owner)
        {
            _target_array = scr_get_target_array();
            _length = array_length(_target_array);
        }
        
        for (var i = 0; i < _length; i++)
        {
            target = _target_array[i];
            
            if (target.object_index != o_runic_boulder)
            {
                with (target)
                    last_attacker = other.owner;
                
                scr_damage_with_calc(target, true, 0, id, true);
                
                if (object_is_ancestor(target.object_index, o_enemy))
                {
                    if (scr_chance_value(((50 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) - target.Knockback_Resistance))
                        scr_cast_knockback(owner, target);
                }
            }
        }
    }
    
    with (owner)
    {
        if (other.attack_count == 0)
            scr_audio_play_at(choose(2035));
        else
            scr_audio_play_at(choose(2051, 2052));
    }
}

effect_id = scr_onUnitEffectDestroy(effect_id);
