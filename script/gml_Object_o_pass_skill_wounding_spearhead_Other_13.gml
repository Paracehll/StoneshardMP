event_inherited();

if (is_open)
{
    var _max_dmg = math_round(owner.STR + owner.AGL);
    
    with (owner)
    {
        var _dmg = other.target.max_hp * 0.1;
        var _add_damage = min(_dmg, _max_dmg) / (CRTD / 100);
        _add_damage /= (Weapon_Damage / 100);
        
        if (Piercing_Damage > 0)
            Piercing_Damage += _add_damage;
        else
            Slashing_Damage += _add_damage;
        
        Bodypart_Damage += 20;
    }
}
