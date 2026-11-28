DamageType = "Rending_Damage";

if (instance_exists(target) && instance_exists(owner))
{
    var _bleed_count = scr_instance_exists_in_list(6043, target.buffs, true);
    
    with (owner)
    {
        scr_skill_attack();
        scr_hit_deformation(other.target, 5652);
        
        if (attack_result == "miss" || attack_result == "block" || attack_result == "critBlock")
        {
            with (o_bloodletterng_hit)
                is_bleeding = false;
        }
        
        if (instance_exists(target))
        {
            if (scr_instance_exists_in_list(6043, target.buffs, true) > _bleed_count)
                scr_map_kd_decrease(2);
        }
    }
}

instance_destroy();
