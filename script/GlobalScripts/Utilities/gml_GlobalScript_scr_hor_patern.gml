function scr_hor_patern(arg0, arg1)
{
    if (scr_pat_prototype(arg0, arg1, 0, 1) && scr_pat_prototype(arg0, arg1, 0, -1))
        return true;
}
