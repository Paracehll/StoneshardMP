if (!instance_exists(owner))
    exit;

if (!instance_exists(target))
    exit;

scr_skill_call_buff(6065, owner);
scr_skill_call_passive(6520, owner);
var _crit = (owner.CRTD / 100) * is_crit;
var _target_hp_before = target.HP;
var _target_hp = _target_hp_before;
var _hit;

with (owner)
    _hit = scr_skill_attack("shield");

var _chance = (2 * owner.AGL) + (2 * owner.PRC);
var _block_restore = (-5 + (2 * owner.Vitality)) / 100;

if (_hit)
{
    scr_skill_call_passive(6521, owner, target);
    
    with (target)
    {
        if (scr_chance_value((_chance + _crit) - Stun_Resistance))
        {
            if (other.owner.attack_result != "fumble" && other.owner.attack_result != "fumbleBlock")
            {
                if (scr_effect_create(5920, 4, id, other.owner))
                    scr_skill_call_passive(6596, other.owner);
            }
        }
        
        _target_hp = HP;
    }
    
    with (owner)
    {
        var _add_block = 0;
        
        if (scr_shield_get_weight() == "Heavy")
            _add_block = (_target_hp_before - _target_hp) * 0.3;
        
        scr_block_restore(_block_restore + (_add_block / 100));
    }
}

event_inherited();
