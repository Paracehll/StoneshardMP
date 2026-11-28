var _instance = scr_findNearestInstanceDepth(4563, mouse_x, mouse_y);

if (_instance != -4 && scr_isNearestInstanceDepth(_instance, 4018, global.guiMouseX, global.guiMouseY))
{
    with (_instance)
    {
        if (sprite_exists(sprite_index))
        {
            var _offsetX = (sprite_get_xoffset(sprite_index) + keyboard_check_pressed(vk_right)) - keyboard_check_pressed(vk_left);
            var _offsetY = (sprite_get_yoffset(sprite_index) + keyboard_check_pressed(vk_down)) - keyboard_check_pressed(vk_up);
            var _depth = (depth_add + mouse_wheel_down()) - mouse_wheel_up();
            depth_add = _depth;
            sprite_set_offset(sprite_index, _offsetX, _offsetY);
            draw_sprite_ext(s_point, 0, x, y, 1, 1, 0, c_red, 1);
            scr_drawText(x, y - 50, sprite_get_name(sprite_index) + "\n" + "[" + string(_offsetX) + ", " + string(_offsetY) + "]" + "\n" + string(_depth), 16777215, 1, 2);
        }
    }
}
