var _dmg = 6 + (0.3 * owner.Legs_DEF) + (0.4 * owner.STR);
var _hit_chance = 100 + (2 * owner.PRC);
var _cta = -(3 * owner.AGL);
var _armor_piercing = owner.STR;
var _crt = owner.PRC;
var _fmb = 30 - (1.5 * owner.AGL);

with (owner)
{
    scr_damage_chance_reset();
    Blunt_Damage = _dmg;
    Hit_Chance = _hit_chance;
    Knockback_Chance = -200;
    Armor_Piercing = _armor_piercing;
    CRT = _crt;
    Armor_Piercing = _armor_piercing;
    FMB = _fmb;
}

with (target)
{
    scr_temp_incr_atr("CTA", _cta, 0, id, id);
    Body_Part_target = scr_choose_body_part("rlegs", "legs", "tors");
}
