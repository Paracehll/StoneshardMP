if (instance_exists(owner))
{
    var _blunt_damage = 9;
    var _poison_dmage = 6;
    var _unholy_damage = 6;
    var _armor_piercing = 33;
    
    with (owner)
    {
        scr_damage_chance_reset();
        Blunt_Damage = _blunt_damage;
        Poison_Damage = _poison_dmage;
        Unholy_Damage = _unholy_damage;
        Armor_Piercing = _armor_piercing;
    }
    
    with (target)
        CTA = 0;
}
