function scr_create_aura_zone()
{
    var _id = argument[0];
    var _range = argument[1];
    var i = -_range;
    
    while (i <= _range)
    {
        var j = -_range;
        
        while (j <= _range)
        {
            if (i == 0 && j == 0)
            {
            }
            else
            {
                with (instance_create_depth(x + (26 * i), y + (26 * j), 0, o_skill_aura_zone))
                {
                    spell = _id.object_index;
                    owner = _id;
                    is_activate = true;
                    ds_list_add(_id.aura, id);
                    
                    if (argument_count > 2)
                        event = argument[2];
                }
            }
            
            j += 1;
        }
        
        i += 1;
    }
}
