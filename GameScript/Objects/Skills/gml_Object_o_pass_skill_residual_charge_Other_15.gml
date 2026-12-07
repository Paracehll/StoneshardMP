event_inherited();

if (is_open && instance_exists(owner) && scr_instance_exists_in_list(6760, owner.buffs))
{
    var _count = 0;
    
    if (is_enemy_skill)
    {
        with (owner)
        {
            var _size = array_length(skill_id_name);
            
            for (var i = 0; i < _size; i++)
            {
                var _skill = skill_id_name[i];
                var _skill_branch = scr_get_value_Dmap(_skill, "Branch");
                
                if (_skill_branch == "electromancy")
                    _count++;
            }
        }
    }
    else
    {
        with (o_skill_category_electromancy)
        {
            var _size = array_length(skill);
            
            for (var i = 0; i < _size; i++)
            {
                if (skill[i].is_open)
                    _count++;
            }
        }
    }
    
    _count = min(_count, 6);
    scr_temp_incr_atr("Shock_Resistance", -0.5 * _count, 6, target, target);
}
