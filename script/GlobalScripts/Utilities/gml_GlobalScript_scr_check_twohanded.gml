function scr_check_twohanded(arg0 = id)
{
    var _twohanded = false;
    
    with (arg0)
    {
        if (object_is_ancestor(object_index, o_player))
        {
            with (o_inv_right_hand)
            {
                if (instance_exists(children) && children.character_sprite_hands == 2)
                    _twohanded = true;
            }
            
            with (o_inv_left_hand)
            {
                if (instance_exists(children) && children.character_sprite_hands == 2)
                    _twohanded = true;
            }
        }
    }
    
    return _twohanded;
}
