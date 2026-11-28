function scr_stonemod_clip_begin(arg0, arg1, arg2, arg3)
{
    if (!variable_global_exists("stonemod_clip_stack"))
        global.stonemod_clip_stack = [];
    
    array_push(global.stonemod_clip_stack, [matrix_get(0), matrix_get(1), matrix_get(2)]);
    surface_set_target(arg0);
    draw_clear_alpha(c_black, 0);
    matrix_set(2, matrix_build(-arg2, -arg3, 0, 0, 0, 0, arg1, arg1, 1));
}
