event_inherited();

if (!is_load)
{
    with (target)
        scr_guiAnimation_ext(x, y, 1012, 1, 1);
}

if (!instance_exists(owner))
{
    instance_destroy();
}
else
{
    var _exist = false;
    
    with (object_index)
    {
        if (id != other.id)
        {
            if (target == other.target)
            {
                _exist = true;
                
                with (owner)
                {
                    var _buff = scr_instance_exists_in_list(6093);
                    
                    with (_buff)
                        instance_destroy();
                }
            }
        }
    }
    
    if (_exist)
    {
        destroy_anim = false;
        actionsLogDrop = false;
        instance_destroy();
        exit;
    }
    
    event_user(5);
}
