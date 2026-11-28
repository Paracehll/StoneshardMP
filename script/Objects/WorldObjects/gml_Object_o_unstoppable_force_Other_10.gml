if (!instance_exists(owner))
    exit;

category = "weapon";
var hit = 0;

if (target.object_index != o_skill_aoe_zone)
{
    with (owner)
    {
        hit = scr_skill_attack("type");
        
        with (other.target)
            diss += 100;
        
        scr_skill_hit(403);
        scr_atr_calc(id);
    }
    
    if (hit)
    {
        if (object_is_ancestor(target.object_index, o_unit))
        {
            var _owner = owner.id;
            
            with (target)
            {
                if (HP < 1)
                {
                    with (o_pass_skill_blow_after_blow)
                    {
                        if (owner == _owner)
                        {
                            if (scr_instance_exists_in_list(6084, owner.buffs))
                                add_duration = 1;
                            
                            event_user(3);
                        }
                    }
                }
            }
            
            if (target.is_take_knockback)
            {
                scr_temp_effect_update(object_index, owner, "Skills_Energy_Cost", -10, 3, 3);
                
                if (scr_instance_exists_in_list(6084, owner.buffs))
                {
                    with (target)
                    {
                        if (is_player())
                        {
                            scr_skill_change_KD(6423, 3);
                        }
                        else if (object_is_ancestor(object_index, o_enemy))
                        {
                            if (!scr_passive_skill_is_open(268))
                            {
                                var _len = array_length(skill_id_name);
                                
                                for (var i = 0; i < _len; i++)
                                {
                                    var _skill = skill_id_name[i];
                                    var _kd = scr_get_value_Dmap(_skill, "KD");
                                    var _set_kd = 3 + _kd;
                                    scr_set_kd(_skill, "KD", _set_kd);
                                }
                            }
                        }
                    }
                }
            }
        }
        
        scr_skill_create_impact(target.x, target.y);
    }
}
