function scr_crit_death(arg0, arg1 = false)
{
    if (HP < 1 && object_is_ancestor(object_index, o_enemy))
    {
        switch (lastDamage)
        {
            case "Fire":
                if (critDeathAnimationFraction == "Human" || critDeathAnimationFraction == "Proselyte")
                {
                    corpse_type = 3791;
                    scr_random_speech("fireDeathBandit", -4, id);
                }
                else if (critDeathAnimationFraction == "Skeleton")
                {
                    corpse_type = 3792;
                }
                
                break;
            
            case "Shock":
                if (critDeathAnimationFraction == "Human")
                    corpse_type = 2554;
                else if (critDeathAnimationFraction == "Skeleton")
                    corpse_type = 9572;
                else if (critDeathAnimationFraction == "Proselyte")
                    corpse_type = 108;
                
                break;
            
            case "Arcane":
                if (critDeathAnimationFraction == "Human")
                    corpse_type = 9244;
                else if (critDeathAnimationFraction == "Skeleton")
                    corpse_type = 363;
                else if (critDeathAnimationFraction == "Proselyte")
                    corpse_type = 14;
                
                break;
        }
        
        if (is_player(arg0))
        {
            if (!arg1)
                is_crit_death = true;
            else
                is_crit_magic_death = true;
        }
    }
}
