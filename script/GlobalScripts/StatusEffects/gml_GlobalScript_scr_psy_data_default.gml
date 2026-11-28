function scr_psy_data_default(arg0)
{
    ds_map_set(arg0, "TrigNoEnemies", 0);
    ds_map_set(arg0, "TrigLowHP", 0);
    ds_map_set(arg0, "TrigHighHP", 0);
    ds_map_set(arg0, "TrigCurrent", "TrigNo");
    ds_map_set(arg0, "TrigAccumCurrent", "TrigNo");
    ds_map_set(arg0, "ModCurrent", "ModNoState");
    ds_map_set(arg0, "MoraleSanityState", "HighMoraleHighSanity");
    ds_map_set(arg0, "SecondWind", 0);
    ds_map_set(arg0, "Heroism", 0);
    ds_map_set(arg0, "Optimism", 0);
    ds_map_set(arg0, "DeathWish", 0);
    ds_map_set(arg0, "Frenzy", 0);
    ds_map_set(arg0, "Megalomania", 0);
    ds_map_set(arg0, "Panic", 0);
    ds_map_set(arg0, "Anxiety", 0);
    ds_map_set(arg0, "Pessimism", 0);
    ds_map_set(arg0, "Catharsis", 0);
    ds_map_set(arg0, "Irrationality", 0);
    ds_map_set(arg0, "Paranoia", 0);
    ds_map_set(arg0, "Morale", 100);
    ds_map_set(arg0, "MoraleSituational", 50);
    ds_map_set(arg0, "MoraleTemporary", 0);
    ds_map_set(arg0, "MoraleDiet", 35);
    ds_map_set(arg0, "MoraleRest", 15);
    ds_map_set(arg0, "Sanity", 100);
    ds_map_set(arg0, "SanitySituational", 50);
    ds_map_set(arg0, "SanityLifestyle", 35);
    ds_map_set(arg0, "SanityRest", 15);
    ds_map_set(arg0, "LifestyleSanityCoef", 0);
    ds_map_set(arg0, "RestSanityCoef", 0);
    ds_map_set(arg0, "RestMoraleCoef", 0);
    ds_map_set(arg0, "MoraleDietPenalty", 0);
    ds_map_set(arg0, "CritTime", 0);
    ds_map_set(arg0, "MiracleTime", 0);
    ds_map_set(arg0, "DietDishTime", -1);
    ds_map_set(arg0, "DietDishAccum", 0.1);
    ds_map_set(arg0, "BlessTime", -1);
    ds_map_set(arg0, "ChatTime", 0);
    ds_map_set(arg0, "BookTime", 0);
    ds_map_set(arg0, "SanityNPCTradeTime", 0);
    ds_map_set(arg0, "SanityBlessDwarfAccum", 0);
    ds_map_set(arg0, "MoraleCookMax", 0);
    ds_map_set(arg0, "SanityCookMax", 0);
    ds_map_set(arg0, "SanityCraftMax", 0);
    ds_map_set(arg0, "SecondWindRandomCD", 0);
    
    if (ds_map_exists(arg0, "DietMoraleList"))
    {
        var _list = ds_map_find_value(arg0, "DietMoraleList");
        _list = __dsDebuggerListDestroy(_list);
        ds_map_delete(arg0, "DietMoraleList");
    }
    
    ds_map_add_list(arg0, "DietMoraleList", __dsDebuggerListCreate());
    
    if (ds_map_exists(arg0, "MoraleDietPenaltyMap"))
    {
        var _map = ds_map_find_value(arg0, "MoraleDietPenaltyMap");
        _map = __dsDebuggerMapDestroy(_map);
        ds_map_delete(arg0, "MoraleDietPenaltyMap");
    }
    
    ds_map_add_map(arg0, "MoraleDietPenaltyMap", __dsDebuggerMapCreate());
    ds_map_set(arg0, "SecondWindCD", 0);
    ds_map_set(arg0, "HeroismCD", 0);
    ds_map_set(arg0, "OptimismCD", 0);
    ds_map_set(arg0, "DeathWishCD", 0);
    ds_map_set(arg0, "FrenzyCD", 0);
    ds_map_set(arg0, "MegalomaniaCD", 0);
    ds_map_set(arg0, "PanicCD", 0);
    ds_map_set(arg0, "AnxietyCD", 0);
    ds_map_set(arg0, "PessimismCD", 0);
    ds_map_set(arg0, "CatharsisCD", 0);
    ds_map_set(arg0, "IrrationalityCD", 0);
    ds_map_set(arg0, "ParanoiaCD", 0);
    ds_map_set(arg0, "SecondWindDelay", 0);
    ds_map_set(arg0, "HeroismDelay", 0);
    ds_map_set(arg0, "OptimismDelay", 0);
    ds_map_set(arg0, "DeathWishDelay", 0);
    ds_map_set(arg0, "FrenzyDelay", 0);
    ds_map_set(arg0, "MegalomaniaDelay", 0);
    ds_map_set(arg0, "PanicDelay", 0);
    ds_map_set(arg0, "AnxietyDelay", 0);
    ds_map_set(arg0, "PessimismDelay", 0);
    ds_map_set(arg0, "CatharsisDelay", 0);
    ds_map_set(arg0, "IrrationalityDelay", 0);
    ds_map_set(arg0, "ParanoiaDelay", 0);
    return arg0;
}
