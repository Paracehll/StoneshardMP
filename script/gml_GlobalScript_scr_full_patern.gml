function scr_full_patern(arg0, arg1)
{
    if (scr_pat_prototype(arg0, arg1, 0, 0) && scr_pat_prototype(arg0, arg1, 0, 1) && scr_pat_prototype(arg0, arg1, 1, 0) && scr_pat_prototype(arg0, arg1, 1, 1) && scr_pat_prototype(arg0, arg1, 0, -1) && scr_pat_prototype(arg0, arg1, -1, 0) && scr_pat_prototype(arg0, arg1, -1, -1) && scr_pat_prototype(arg0, arg1, 1, -1) && scr_pat_prototype(arg0, arg1, -1, 1))
        return true;
}
