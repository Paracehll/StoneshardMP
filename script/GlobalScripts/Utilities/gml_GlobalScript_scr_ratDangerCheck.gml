function scr_ratDangerCheck(arg0)
{
    return collision_circle(x, y, arg0, o_unit, false, false) != -4;
}
