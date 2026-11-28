function scr_skill_can_interact()
{
    var can_interract = false;
    
    if (pointed == "Target Area")
        can_interract = true;
    else if ((scr_can_interract_native(aoe_target, target, range) && (scr_can_interract_path(target, aoe_target, range) || ignore_interact)) && scr_skill_conditions())
        can_interract = true;
    
    if (pointed == "Target Object")
    {
        if (instance_exists(target))
        {
            if (!target.visible)
                can_interract = false;
            else if (instance_is(target, 3804) && scr_instance_exists_in_list(5233, target.buffs))
                can_interract = false;
            
            if (filter == scr_water_filter && can_interract)
                can_interract = scr_water_filter(o_player.x, o_player.y, target.x, target.y);
        }
        else
        {
            can_interract = false;
        }
    }
    
    if ((mouse_x div 26) == o_player.grid_x && (mouse_y div 26) == o_player.grid_y && !self_cast)
    {
        if (scr_cursor_get_pointed_instance() != target)
            can_interract = false;
    }
    
    if (pointed != "Target Object" || is_missile)
    {
        if (!collision_point(mouse_x, mouse_y, o_aoe_range, 0, 0))
        {
            can_interract = false;
        }
        else if (is_missile)
        {
            if (scr_projectile_have_barriers(o_player.x, o_player.y, mouse_x, mouse_y))
                can_interract = false;
        }
    }
    else if (instance_exists(target))
    {
        var _is_placelist_check = false;
        
        if (object_is_ancestor(target.object_index, o_unit))
        {
            if (target.is_poly_cell)
                _is_placelist_check = true;
        }
        
        if (instance_is(target, 3803))
            _is_placelist_check = true;
        
        if (_is_placelist_check)
        {
            if (can_interract)
            {
                can_interract = false;
                var _placelist = target.placelist;
                var _count = array_length(_placelist);
                var _target_x = target.x div 26;
                var _target_y = target.y div 26;
                
                for (var i = 0; i < _count; i += 2)
                {
                    var _x = _target_x + _placelist[i];
                    var _y = _target_y + _placelist[i + 1];
                    _x = (_x * 26) + 13;
                    _y = (_y * 26) + 13;
                    
                    if (collision_point(_x, _y, o_aoe_range, false, false))
                    {
                        can_interract = true;
                        break;
                    }
                }
            }
        }
        else if (!collision_point(target.x, target.y, o_aoe_range, 0, 0))
        {
            can_interract = false;
        }
    }
    
    if (pointed == "Target Area" && !is_moving)
    {
        if (scr_get_value_Dmap(skill, "Pattern") != "line")
            can_interract = true;
    }
    
    if (position_meeting(global.guiMouseX, global.guiMouseY, c_GUI))
        can_interract = false;
    
    if (o_player.is_moving)
        can_interract = false;
    
    return can_interract;
}
