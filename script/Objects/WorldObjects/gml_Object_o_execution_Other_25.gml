var WD = 0;
var _crt = 0;
var _crtd = 0;

with (target)
{
    WD = (max_hp - HP) / (max_hp / 100);
    
    with (o_wound)
    {
        if (target == other.id)
            _crt += (5 * form);
    }
    
    _crtd += (20 * scr_instance_in_list(6043, buffs, 0));
    Body_Part_target = scr_choose_body_part("head");
}

WD *= (1 + (0.05 * owner.STR) + (0.025 * owner.AGL) + (0.025 * owner.PRC));

with (owner)
{
    CRT += _crt;
    CRTD += _crtd;
    Weapon_Damage += WD;
}
