var _target = scr_buff_check_target(target);
var _dur = 0;

with (o_db_bleed_parent)
{
    if (target == _target)
        _dur += 1;
}

var _armor_piercing = 1;
var _wd = 1;

with (target)
{
    _wd = (max_hp - HP) / (max_hp / 100);
    Body_Part_target = scr_choose_body_part(choose("head", "tors"));
}

var _skill_armor_piercing = 2 * owner.STR * _armor_piercing;
var _skill_wd = (1 + ((0.025 * owner.AGL) + (0.025 * owner.PRC))) * _wd;
var _bodypartdamage = 2 * owner.PRC * _dur;

with (owner)
{
    Armor_Piercing += _skill_armor_piercing;
    Weapon_Damage += _skill_wd;
    Bodypart_Damage += _bodypartdamage;
}
