function scr_vert_patern(arg0, arg1)
{
    if (scr_pat_prototype(arg0, arg1, 1, 0) && scr_pat_prototype(arg0, arg1, -1, 0))
        return true;
}
