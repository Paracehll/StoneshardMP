var _crt = math_round(0.5 * owner.AGL);
var _wd = math_round(5 + owner.AGL + owner.PRC);
var _bd = math_round(5 + owner.PRC + owner.AGL);
var _immob = math_round(30 + (1.5 * owner.STR) + (1.5 * owner.PRC));
var _knockback = math_round(30 + owner.STR + owner.AGL);

with (owner)
{
    CRT += _crt;
    
    if (scr_tile_distance_min(id, other.target) == 1)
    {
        Weapon_Damage += _wd;
        Knockback_Chance += _knockback;
    }
    else
    {
        Bodypart_Damage += _bd;
        Immob_Chance += _immob;
    }
}

with (target)
    Body_Part_target = scr_choose_body_part(choose("rlegs", "legs"));
