var _bleed_chance = 30 + (1.5 * owner.AGL) + (1.5 * owner.STR);
var _bodypart_damage = 3 * owner.PRC;

if (instance_exists(target))
{
    if (scr_instance_exists_in_list(5917, target.buffs))
    {
        _bleed_chance *= 2;
        _bodypart_damage *= 2;
    }
}

with (owner)
{
    Bleeding_Chance += _bleed_chance;
    Bodypart_Damage += _bodypart_damage;
}

with (target)
    Body_Part_target = scr_choose_body_part(choose("rhand", "lhand"));
