function scr_globaltile_reputation_calc(arg0)
{
    if (0 || global.playerGridX == -4)
        return 0;
    
    if (arg0 > 0)
    {
        with (o_player)
            arg0 *= (ReputationGainGlobal / 100);
    }
    
    return math_round(arg0);
}
