if (is_data_exist)
{
    var _target = target;
    var _id = id;
    var _object_index = object_index;
    
    with (o_buff_stance)
    {
        if (id != _id)
        {
            if (target == _target)
            {
                if (object_index == _object_index)
                {
                    destroy_anim = false;
                    actionsLogDrop = false;
                }
                
                instance_destroy();
            }
        }
    }
}
