var _hit_chance = math_round(50 + (2.5 * owner.PRC) + (2.5 * owner.AGL));
var _blunt_damage = math_round((0.5 * owner.Body_DEF) + (0.5 * owner.STR));
var _stagger_chance = math_round(70 + owner.STR + owner.Vitality);
var _stun_chance = math_round(60 + (2 * owner.STR) + (2 * owner.Vitality));
var _wd = max(math_round(0.33 * owner.EVS), 0);
var _armor_piercing = max(math_round(50 + owner.STR), 0);
var _fmb = max(25 - (1.5 * owner.AGL), 0);

with (owner)
{
    Hit_Chance = _hit_chance - other.target.EVS;
    Blunt_Damage = _blunt_damage;
    Armor_Piercing = _armor_piercing;
    FMB = _fmb;
    Stagger_Chance = _stagger_chance;
    CRT = 0;
    var _body;
    
    if (is_player())
        _body = scr_body_get_weight();
    else
        _body = Armor_Type;
    
    if (_body == "Heavy")
    {
        Stun_Chance = _stun_chance;
    }
    else if (_body == "Light")
    {
        Weapon_Damage += _wd;
        scr_temp_incr_atr("Weapon_Damage", _wd, 2, id, id, false, false);
    }
}

with (target)
    scr_temp_incr_atr("CTA", -100, 0, id, id);
