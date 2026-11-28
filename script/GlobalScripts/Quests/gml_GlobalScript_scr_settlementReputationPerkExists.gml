function scr_settlementReputationPerkExists(arg0, arg1, arg2)
{
    return scr_array_get_index(scr_settlementReputationTierGetPerks(arg0, scr_settlementReputationTierGet(arg1)), arg2) != -1;
}
