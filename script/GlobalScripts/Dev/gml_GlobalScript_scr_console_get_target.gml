function scr_console_get_target(arg0 = 0)
{
    switch (arg0)
    {
        case "true":
        case 1:
            return collision_point(mouse_x, mouse_y, o_unit, 0, 0);
            break;
        
        case "false":
        case 0:
            return 5376;
            break;
        
        default:
            scr_console_output_list("target argument must be boolean", red);
            return -4;
            break;
    }
}
