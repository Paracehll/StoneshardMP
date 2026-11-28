function scr_skill_right_on_target(arg0)
{
    if (instance_exists(o_pass_skill_right_on_target))
    {
        if (o_pass_skill_right_on_target.is_open)
        {
            if (arg0 == 1)
            {
                Hit_Chance += 7;
                FMB -= 7;
                CRT += 3;
            }
        }
        else
        {
            Hit_Chance += 4;
            FMB -= 4;
        }
    }
}
