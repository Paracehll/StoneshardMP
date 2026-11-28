event_inherited();
is_load = false;

if (!instance_exists(o_inv_head))
    exit;

if (image_index == 0)
{
    image_index = 1;
    var _target = o_inv_head.children;
    
    if (instance_exists(_target))
    {
        if (_target.visorSwitch != "")
        {
            is_load = _target.i_index_shift;
            image_index = 0;
        }
    }
    
    if (is_load)
    {
        sprite_index = s_visor_off;
        name = name_no_load;
        desc = desc_no_load;
    }
    else
    {
        sprite_index = s_visor_on;
        name = name_is_load;
        desc = desc_is_load;
    }
}
