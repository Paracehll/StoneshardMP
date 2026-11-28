if (!instance_exists(owner))
    exit;

category = "weapon";

if (target.object_index != o_skill_aoe_zone)
{
    var _cta = 0.75 * owner.PRC;
    
    with (owner)
    {
        scr_skill_attack("sword");
        
        if (attack_result != "miss")
            scr_temp_effect_update(other.object_index, id, "CTA", _cta, 5, 3);
        
        scr_atr_calc_combat();
    }
    
    if (instance_exists(target))
        scr_skill_create_impact(target.x, target.y);
    
    with (target)
        diss += 100;
}

event_inherited();
