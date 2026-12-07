event_inherited();
Fire_Damage = 9;

if (instance_exists(owner))
{
    if (owner.state == "attack")
    {
        with (owner)
            Body_Part_target = "tors";
        
        scr_damage_with_calc(owner);
    }
}

stats_calculate();
