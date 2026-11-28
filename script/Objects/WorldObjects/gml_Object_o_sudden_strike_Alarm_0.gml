if (instance_exists(owner) && instance_exists(target))
{
    var _chance = 50 + owner.AGL;
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        
        if (is_player())
            scr_skill_category_change_KD(5808, 2);
        else
            scr_skill_category_change_KD_enemy(id, -2);
        
        if (scr_skill_attack(other.type) && attack_result != "miss" && attack_result != "fumble" && attack_result != "fumbleBlock" && is_deal_damage)
        {
            with (other.target)
            {
                if (is_player())
                {
                    with (o_skill_ico)
                    {
                        if (is_open && !passive)
                            scr_set_kd(skill, "KD", scr_get_value_Dmap(skill, "KD") + 2);
                    }
                    
                    with (o_skill)
                        scr_set_kd(skill, "KD", scr_get_value_Dmap(skill, "KD") + 2);
                }
                else if (!scr_passive_skill_is_open(268))
                {
                    for (var i = 0; i < array_length(skill_id_name); i++)
                    {
                        var _skill = skill_id_name[i];
                        scr_set_kd(_skill, "KD", scr_get_value_Dmap(_skill, "KD") + 3);
                    }
                }
            }
        }
    }
    
    event_inherited();
}
else
{
    event_inherited();
}
