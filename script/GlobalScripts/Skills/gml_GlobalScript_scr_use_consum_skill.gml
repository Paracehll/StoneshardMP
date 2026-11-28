function scr_use_consum_skill(arg0, arg1, arg2 = true)
{
    if (arg0)
    {
        var _x = -100000;
        var _y = -100000;
        
        if (arg2)
        {
            _x = interact_id.x;
            _y = interact_id.y;
        }
        
        if (object_is_ancestor(arg1, o_medical_tab_skill))
            scr_characterMenuChangeTab(1);
        
        with (instance_create_depth(_x, _y, 0, arg1))
        {
            if (parent_is_instance || arg2)
                parent = arg0;
            else
                parent = arg0.data;
            
            if (arg2)
            {
                var _alpha = 1;
                show = false;
                interact_id = other.interact_id;
                
                with (interact_id)
                {
                    _alpha = image_alpha;
                    image_alpha = 1;
                }
                
                event_user(1);
                
                with (interact_id)
                    image_alpha = _alpha;
            }
            else
            {
                event_user(10);
            }
        }
    }
}
