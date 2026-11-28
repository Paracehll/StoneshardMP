var _bleed_count = 0;
var _hp = 0;
var _knockback_chance = math_round(40 + (2 * owner.STR));
var _bodypart_damage = math_round((2 * owner.AGL) + (2 * owner.PRC));

with (target)
{
    _bleed_count = scr_instance_in_list(6043, buffs, 0);
    _hp = scr_percent_hp(0.2);
}

with (owner)
{
    Bodypart_Damage += (_bodypart_damage * _bleed_count * _hp);
    Knockback_Chance += ((_knockback_chance * _bleed_count) + (_hp * _knockback_chance));
}
