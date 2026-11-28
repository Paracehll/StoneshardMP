event_inherited();

if (instance_exists(owner) && (is_enemy_skill || scr_is_weapon_type_shooting()) && scr_instance_exists_in_list(6091, owner.buffs))
{
    var _count = 1;
    
    if (is_enemy_skill)
    {
        if (owner.isCrossbowmanEnemy || owner.isSlingman)
            _count = 2;
        
        scr_skill_category_change_KD_enemy(owner, -_count, "ranged");
    }
    else
    {
        if (owner.isCrossbowman || owner.isSlingman)
            _count = 2;
        
        scr_skill_category_change_KD(5823, _count);
    }
    
    repeat (_count)
        scr_temp_effect_update(object_index, owner, "Weapon_Damage", 5, 8, 4, false);
}
