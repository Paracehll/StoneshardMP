event_inherited();

if (instance_exists(owner))
{
    var _knockback_chance = 80 + (2 * owner.STR);
    
    with (owner)
    {
        if (object_index == o_vampire_archont_beast)
            Knockback_Chance = 120;
        else
            Knockback_Chance = _knockback_chance;
    }
}
