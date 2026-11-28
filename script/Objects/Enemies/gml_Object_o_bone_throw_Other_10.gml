event_user(1);

if (instance_exists(owner))
{
    Piercing_Damage = 0.5 * owner.STR;
    Poison_Damage = 4;
    Unholy_Damage = 4;
    Armor_Piercing = 3 * owner.PRC;
}

event_inherited();

with (target)
    scr_audio_play_at(1803);

global.achRightBackatYou = owner;

if (damage_done > 0)
{
    if (instance_exists(target))
    {
        var _bleed_chance = 10 + owner.STR + owner.PRC;
        var _daze_chance = 10 + owner.AGL + owner.PRC;
        
        with (target)
        {
            if (object_is_ancestor(object_index, o_unit))
            {
                var _resistance = scr_get_body_resistance(id, Body_Part);
                
                if (scr_chance_value(_bleed_chance - _resistance))
                    scr_bleedChange(id, Body_Part, irandom_range(4, 8), _resistance);
                
                if (scr_chance_value(_daze_chance - Stun_Resistance))
                    scr_effect_create(5920, 2, id, other.owner);
            }
        }
    }
}
