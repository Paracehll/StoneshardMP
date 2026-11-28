var _stun_chance = math_round(10 + (2 * owner.STR) + (2 * owner.PRC));
var _bodypart_damage = math_round(5 + owner.PRC + owner.AGL);

with (owner)
{
    if (scr_instance_exists_in_list(6084))
    {
        Stagger_Chance += 50;
        Immob_Chance += 50;
    }
    
    Stun_Chance += _stun_chance;
    Bodypart_Damage += _bodypart_damage;
    Knockback_Chance -= 100;
}

with (target)
    Body_Part_target = scr_choose_body_part("head");
