if (instance_exists(target))
{
    with (owner)
    {
        scr_skill_attack("2hmace");
        scr_atr_calc_combat();
        scr_skill_hit();
        
        if (other.target.HP < 1)
            scr_skill_call_passive(6631, id);
    }
}

instance_destroy();
