with (owner)
{
    if (!is_player())
    {
        Weapon_Damage *= 0.7;
        
        if (first_turn)
        {
            Hit_Chance -= 5;
            FMB += 5;
        }
    }
    else
    {
        Hit_Chance -= 5;
        FMB += 5;
    }
    
    Knockback_Chance = 0;
}
