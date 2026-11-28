if (!instance_exists(owner))
    exit;

var _crit = (owner.CRTD / 100) * is_crit;
var hit = 0;
var _chance = 40 + owner.STR + owner.AGL;
var _stagger_chance = 60 + (2 * owner.STR);

if (target.object_index != o_skill_aoe_zone)
{
    var _hit;
    
    with (owner)
        _hit = scr_skill_attack("shield");
    
    scr_skill_create_impact(target.x, target.y, 879);
    
    if (instance_exists(target))
    {
        if (_hit)
            scr_skill_call_passive(6521, owner, target);
        
        if (object_is_ancestor(target.object_index, o_unit))
        {
            var _block_recovery = 0.5 * owner.Vitality;
            
            with (main_owner)
            {
                scr_temp_incr_atr("Block_Recovery", _block_recovery, 3, id, id, true);
                
                if (is_player())
                    scr_skill_category_change_KD(5824, 2);
                else
                    scr_skill_category_change_KD_enemy(id, -2, "shield");
            }
            
            if (_hit)
            {
                if (_stagger_chance - target.Knockback_Resistance && main_owner.attack_result != "fumble" && main_owner.attack_result != "fumbleBlock")
                {
                    if (scr_effect_create(5917, 2, target, main_owner))
                        scr_skill_call_passive(6596, main_owner);
                }
            }
        }
    }
    
    with (target)
    {
        if (other.main_owner.attack_result != "miss")
        {
            scr_temp_effect_update(other.object_index, id, "Stun_Resistance", -20, 6, 2);
            scr_temp_effect_update(other.object_index, id, "Knockback_Resistance", -25, 6, 2);
            
            if (scr_shield_get_weight() == "Heavy")
                scr_temp_effect_update(other.object_index, id, "Damage_Received", 10, 6, 2);
        }
    }
}
