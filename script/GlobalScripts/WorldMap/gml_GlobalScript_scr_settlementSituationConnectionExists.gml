function scr_settlementSituationConnectionExists(arg0)
{
    return (ds_map_find_value_ext(arg0, "connectionDataMap", -1) == -1) ? false : true;
}
