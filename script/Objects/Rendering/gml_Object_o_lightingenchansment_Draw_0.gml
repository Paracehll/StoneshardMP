i_index += 0.2;

if (targetVisible)
{
    if (instance_exists(o_player))
    {
        if (birthdraw)
        {
            with (o_player)
                draw_sprite(s_lighting_enchansment_startcast, other.image_index, x, y);
        }
        else
        {
            image_alpha = 0;
            
            if (o_inv_right_hand.children)
            {
                if (o_inv_right_hand.children.hands == 2)
                {
                    with (o_player)
                        draw_sprite_ext(s_lightinge_twohand, other.i_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1);
                }
                else if (o_inv_right_hand.children.type != "shield")
                {
                    with (o_player)
                        draw_sprite_ext(s_lightinge_righthand, other.i_index, x + (3 * image_xscale * (o_inv_right_hand.children.type == "bow")) + (2 * image_xscale * (o_inv_right_hand.children.type == "sword")), y, image_xscale, image_yscale, image_angle, c_white, 1);
                }
            }
            
            if (o_inv_left_hand.children)
            {
                if (o_inv_left_hand.children.type != "shield")
                {
                    with (o_player)
                        draw_sprite_ext(s_lightinge_lefthand, other.i_index - 4, x, y, image_xscale, image_yscale, image_angle, c_white, 1);
                }
            }
        }
    }
}
