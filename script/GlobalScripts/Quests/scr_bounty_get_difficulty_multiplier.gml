function scr_bounty_get_difficulty_multiplier()
{
    if (!variable_global_exists("bounty_difficulty"))
        return 1;
    
    if (global.bounty_difficulty == "简单")
        return 2;
    
    if (global.bounty_difficulty == "困难")
        return 0.5;
    
    return 1;
}
