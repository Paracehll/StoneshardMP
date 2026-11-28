function scr_mob_material_type(arg0)
{
    material_type = arg0;
    
    switch (arg0)
    {
        case "flesh":
            bHealing_Received += 10;
            break;
        
        case "bones":
            bPhysical_Resistance += 30;
            bBlunt_Resistance -= 20;
            bPiercing_Resistance += 5;
            bPoison_Resistance += 200;
            bNature_Resistance += 40;
            bMagic_Resistance += 10;
            bBleeding_Resistance += 200;
            break;
        
        case "ectoplasm":
            bPhysical_Resistance += 70;
            bNature_Resistance += 65;
            bMagic_Resistance -= -50;
            bPoison_Resistance += 200;
            bBleeding_Resistance += 200;
            Stone_Resistance = 100;
            break;
        
        case "ooze":
            bCaustic_Resistance += 100;
            bPoison_Resistance += 75;
            bFire_Resistance -= 75;
            break;
        
        case "chitin":
            bPhysical_Resistance += 25;
            break;
    }
}
