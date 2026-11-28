function scr_skill_get_duration(arg0, arg1 = id)
{
    if (scr_passive_skill_is_open(3555, arg1))
        arg0 += (0.2 * arg0);
    
    return math_round(arg0);
}
