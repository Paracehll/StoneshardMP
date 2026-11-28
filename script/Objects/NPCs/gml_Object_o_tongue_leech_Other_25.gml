if (instance_exists(owner))
{
    var _piercing_damage = 18;
    var _poison_damage = 6;
    var _unholy_damage = 6;
    
    with (owner)
    {
        var _immob_chance = Immob_Chance + 66;
        var _bleed_chance = Bleeding_Chance + 66;
        scr_damage_chance_reset();
        Piercing_Damage = _piercing_damage;
        Poison_Damage = _poison_damage;
        Unholy_Damage = _unholy_damage;
        Armor_Piercing += 33;
        Immob_Chance = _immob_chance;
        Bleeding_Chance += _bleed_chance;
        Lifesteal += 99;
    }
    
    with (target)
        CTA = 0;
}
