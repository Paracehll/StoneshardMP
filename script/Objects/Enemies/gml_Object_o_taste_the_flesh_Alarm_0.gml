if (instance_exists(target) && instance_exists(owner))
{
    var _wounds_form = 0;
    var _bleed_count = 0;
    
    with (target)
    {
        var _wound_array = scr_instance_in_list(5965, buffs, 1);
        
        if (is_array(_wound_array))
        {
            for (var i = 0; i < array_length(_wound_array); i++)
                _wounds_form += _wound_array[i].form;
        }
        
        _bleed_count = scr_instance_in_list(6043, buffs, 0);
    }
    
    var _hit;
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        _hit = scr_skill_attack();
    }
    
    with (target)
        scr_guiAnimation_ext(x, y, 14999);
    
    if (_hit)
    {
        var _wounds_form_after = 0;
        var _bleed_count_after = 0;
        var _name = scr_actionsLogGetNameSkill(id);
        
        with (target)
        {
            var _wound_array = scr_instance_in_list(5965, buffs, 1);
            
            if (is_array(_wound_array))
            {
                for (var i = 0; i < array_length(_wound_array); i++)
                    _wounds_form_after += _wound_array[i].form;
            }
            
            _bleed_count_after = scr_instance_in_list(6043, buffs, 0);
        }
        
        if (_wounds_form_after > _wounds_form)
        {
            with (owner)
                scr_restore_hp(id, 0.33 * max_hp, _name);
        }
        
        if (_bleed_count_after > _bleed_count)
        {
            with (owner)
                scr_restore_hp(id, 0.1 * max_hp, _name);
        }
    }
}

event_inherited();
