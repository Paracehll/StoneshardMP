function scr_bs_family(arg0)
{
    var fac = string(arg0);
    
    switch (fac)
    {
        case "Undead":
            return 1;
        
        case "Vampire":
            return 2;
        
        case "Brigand":
            return 3;
        
        case "Hive":
        case "omnivore":
        case "carnivore":
        case "herbivore":
            return 4;
        
        case "":
        case "GrandMagistrate":
        case "RottenWillow":
        case "Mercenary":
        case "Neutral":
            return 0;
    }
    
    return 5;
}
