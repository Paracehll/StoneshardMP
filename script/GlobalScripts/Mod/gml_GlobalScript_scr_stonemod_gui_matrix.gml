function scr_stonemod_gui_matrix(arg0)
{
    if (arg0 == 1)
        matrix_set(2, matrix_build_identity());
    else
        matrix_set(2, matrix_build(0, 0, 0, 0, 0, 0, arg0, arg0, 1));
}
