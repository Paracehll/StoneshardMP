function scr_stance_training(arg0)
{
    if (scr_passive_skill_is_open(6579, arg0))
        return 2;
    
    return 0;
}
