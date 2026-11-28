function scr_skill_throw_axe_get_params(arg0)
{
    var _damage_k = 1;
    var _armor_piercing = 10;
    var _loot_object = "Shiv";
    
    switch (arg0.Tier)
    {
        case 1:
            _damage_k = 14;
            _armor_piercing = 15;
            _loot_object = "Peasant Hatchet";
            break;
        
        case 2:
            _damage_k = 14;
            _armor_piercing = 25;
            _loot_object = "Peasant Hatchet";
            break;
        
        case 3:
            _damage_k = 16;
            _armor_piercing = 35;
            _loot_object = "Bearded Hatchet";
            break;
        
        case 4:
            _damage_k = 16;
            _armor_piercing = 50;
            _loot_object = "Bearded Hatchet";
            break;
        
        case 5:
            _damage_k = 18;
            _armor_piercing = 60;
            _loot_object = "Naval Hatchet";
            break;
    }
    
    return [_damage_k * (1 + (0.01 * owner.STR) + (0.02 * owner.AGL)), _armor_piercing, _loot_object];
}
