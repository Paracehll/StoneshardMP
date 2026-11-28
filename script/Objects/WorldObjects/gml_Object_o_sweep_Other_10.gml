if (instance_exists(owner) && instance_exists(target))
{
    var hit = 0;
    
    if (target.object_index != o_skill_aoe_zone)
    {
        with (owner)
        {
            attack_type = "noWeapon";
            hit = scr_skill_attack("noWeapon");
            
            with (other.target)
                diss += 100;
            
            scr_atr_calc_combat();
        }
        
        if (hit)
        {
            scr_skill_create_impact(target.x, target.y);
            
            if (target.HP > 0 && owner.attack_result != "miss" && owner.attack_result != "fumble" && owner.attack_result != "fumbleBlock")
            {
                if (scr_chance_value((65 + (2 * owner.AGL)) - target.Knockback_Resistance))
                {
                    if (scr_effect_create(5922, 2, target, owner))
                        scr_skill_call_passive(6596, owner);
                }
            }
        }
        
        if (owner.attack_result != "miss")
        {
            scr_temp_effect_update(object_index, target, "FMB", 5 + (0.5 * owner.AGL), 4, 2);
            scr_temp_effect_update(object_index, target, "CRT", -(5 + (0.5 * owner.PRC)), 4, 2);
            scr_temp_effect_update(object_index, target, "Weapon_Damage", -(5 + (0.5 * owner.STR)), 4, 2);
        }
    }
}

if (is_player(owner))
{
    if (!instance_exists(o_skill_move))
        scr_guiCreateInteractive(global.guiBaseContainerVisible, 6383, depth, -100, -100);
    
    if (owner.attack_result != "miss")
    {
        with (o_skill_move)
        {
            owner = other.owner;
            is_sweep = true;
            array_push(target_array, other.target);
        }
    }
}
else if (!is_use_skill)
{
    with (owner)
    {
        if (attack_result != "miss")
        {
            var _array = skill_sweep_coords;
            
            if (_array != -4)
            {
                with (o_skill_aoe_zone)
                    is_use_skill = true;
                
                scr_change_coordinat(_array[0], _array[1]);
            }
        }
    }
}
