function scr_stonemod_clip_end(arg0, arg1, arg2, arg3)
{
    surface_reset_target();
    var _matrices = array_pop(global.stonemod_clip_stack);
    matrix_set(0, _matrices[0]);
    matrix_set(1, _matrices[1]);
    matrix_set(2, _matrices[2]);
    draw_surface_ext(arg0, arg2, arg3, 1 / arg1, 1 / arg1, 0, c_white, 1);
}
