function scr_dungeonHasSecretRoom(arg0)
{
    if (global.forceSecret)
        return true;
    
    if (arg0.Tier == 1)
        return false;
    
    return scr_chance_value(5);
}
