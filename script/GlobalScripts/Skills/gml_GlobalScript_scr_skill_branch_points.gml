function scr_skill_branch_points(arg0, arg1 = false, arg2 = 25)
{
    return scr_unit_skill_count(id, !arg1, arg0, -4) * arg2;
}
