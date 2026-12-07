function scr_water_draw(arg0, arg1)
{
    var k = 1.1;
    scr_subtile_fill(arg0 - 2, arg1 - 1, 100, k);
    scr_subtile_fill(arg0 - 1, arg1 - 1, 100, k);
    scr_subtile_fill(arg0, arg1, 100, 1.05);
    scr_subtile_fill(arg0 + 1, arg1 + 1, 100, k);
    scr_subtile_fill(arg0 + 2, arg1 + 1, 100, k);
}
