if (instance_exists(target))
{
    with (owner)
    {
        scr_skill_attack();
        scr_atr_calc_combat();
        scr_skill_hit();
    }
}

instance_destroy();
