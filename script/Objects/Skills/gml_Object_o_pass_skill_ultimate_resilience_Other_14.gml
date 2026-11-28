if (is_enemy_skill || scr_is_weapon_type_any_hand("shield"))
{
    if (attack_result == "block" || attack_result == "fumbleBlock" || attack_result == "critBlock")
    {
        if (damage == 0)
        {
            var _mp = -5 + owner.WIL;
            
            with (owner)
                scr_restore_mp(id, (max_mp / 100) * _mp, scr_actionsLogGetName(other.id));
            
            if (is_enemy_skill)
                scr_skill_category_change_KD_enemy(owner, -2, "shield");
            else
                scr_skill_category_change_KD(5824, 2);
        }
        else
        {
            scr_temp_effect_update(object_index, owner, "Damage_Received", -5, 6, 2);
        }
    }
}
