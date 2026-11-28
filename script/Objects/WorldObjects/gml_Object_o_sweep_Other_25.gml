var _Blunt_Damage = 4 + (0.2 * owner.Legs_DEF) + (0.3 * owner.STR);
var _hit_chance = 80 + (2 * owner.PRC);
var _cta = -(3 * owner.AGL);
var _armor_piercing = owner.STR;
var _fmb = 30 - (1.5 * owner.AGL);
var _crt = owner.PRC;

with (owner)
{
    scr_damage_chance_reset();
    Blunt_Damage = _Blunt_Damage;
    Hit_Chance = _hit_chance;
    Knockback_Resistance = 300;
    Armor_Piercing = _armor_piercing;
    FMB = _fmb;
    CRT = _crt;
}

with (target)
{
    scr_temp_incr_atr("CTA", _cta, 0, id, id);
    Body_Part_target = scr_choose_body_part("rlegs", "legs");
}
