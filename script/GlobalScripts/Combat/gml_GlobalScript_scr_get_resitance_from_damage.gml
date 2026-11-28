function scr_get_resitance_from_damage()
{
    if (variable_instance_exists(target, "Slashing_Resistance"))
    {
        switch (DamageType)
        {
            case "Slashing_Damage":
                return target.Slashing_Resistance;
                break;
            
            case "Piercing_Damage":
                return target.Piercing_Resistance;
                break;
            
            case "Blunt_Damage":
                return target.Blunt_Resistance;
                break;
            
            case "Rending_Damage":
                return target.Rending_Resistance;
                break;
        }
    }
    
    return 0;
}
