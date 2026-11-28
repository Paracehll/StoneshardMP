if (is_allow_actions())
{
    var _isGround = scr_is_ground(mouse_x, mouse_y);
    
    if (_isGround != 1)
    {
        with (instance_create_depth(mouse_x, mouse_y, 0, o_drink_target))
            scr_create_context_menu("Drink", "Fill_Flask");
    }
}
