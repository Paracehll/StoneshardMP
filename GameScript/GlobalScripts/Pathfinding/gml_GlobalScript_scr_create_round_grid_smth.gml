function scr_create_round_grid_smth(arg0, arg1, arg2)
{
    var xx = scr_round_cell(arg0);
    var yy = scr_round_cell(arg1);
    var obj = arg2;
    scr_create_grid_smth(xx, yy, obj);
}
