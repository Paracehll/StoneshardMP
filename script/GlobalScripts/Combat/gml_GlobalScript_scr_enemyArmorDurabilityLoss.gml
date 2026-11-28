function scr_enemyArmorDurabilityLoss(arg0, arg1)
{
    if (object_is_ancestor(object_index, o_enemy) && instance_exists(argument[1]))
    {
        var _bDef = bDEF;
        
        if (_bDef == 0)
            _bDef = 1;
        
        var _Armordamage = 1;
        
        if (object_is_ancestor(argument[1].object_index, o_unit))
            _Armordamage = 1 + (argument[1].Armor_Damage / 100);
        
        ArmorDurability -= (5 * (arg0 / _bDef) * _Armordamage);
        
        if (ArmorDurability < 0)
            ArmorDurability = 0;
        
        scr_def_calc(false);
    }
}
