function scr_faction_get_faction(arg0)
{
    switch (arg0)
    {
        case "o_Undead":
            arg0 = "Undead";
            break;
        
        case "o_vamp":
            arg0 = "Vampire";
            break;
        
        case "o_Bandit":
            arg0 = "Brigand";
            break;
        
        case "o_Rockeater_parent":
            arg0 = "Rockeaters";
            break;
        
        case "o_Insectoid":
            arg0 = "Crawlers";
            break;
        
        case "o_wolf":
            arg0 = "Wolves";
            break;
        
        case "o_bear":
            arg0 = "Bears";
            break;
        
        case "o_gulon":
            arg0 = "Gulons";
            break;
        
        case "o_small_troll":
            arg0 = "Trolls";
            break;
    }
    
    return arg0;
}
