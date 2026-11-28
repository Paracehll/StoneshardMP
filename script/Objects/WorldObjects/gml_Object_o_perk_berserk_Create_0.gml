event_inherited();
scr_atr_add_simple("TrophysRewarded", 0);
scr_atr_add_simple("TrophysBonus", 0);
speech_cd = 0;

if (__is_undefined(scr_atr("trophyTypeList")))
    scr_atr_add_list("trophyTypeList", __dsDebuggerListCreate());

item = -4;
ds_map_set(data, "Weapon_Damage", 0);
scr_perkTriggerAdd(UnknownEnum.Value_0, function()
{
    ds_map_replace(data, "Weapon_Damage", 2 * min(scr_atr("TrophysBonus"), 5));
    
    if (speech_cd)
    {
        speech_cd--;
    }
    else if (!scr_getAgredMobsCount(true))
    {
        with (o_corpse)
        {
            if (scr_tile_distance(id, 5376) <= 4 && object_exists(minibossTrophy))
            {
                other.speech_cd = 40;
                scr_random_speech("trophy_Jorgrim", 100, 5376, true);
                break;
            }
        }
    }
});
scr_perkTriggerAdd(UnknownEnum.Value_7, function(arg0)
{
    with (arg0)
    {
        if (!object_exists(minibossTrophy))
            break;
        
        with (scr_loot(minibossTrophy, x, y, 100))
            scr_contract_item_init();
    }
});
scr_perkTriggerAdd(UnknownEnum.Value_4, function(arg0)
{
    with (arg0)
        scr_temp_effect_update(object_index, 5376, "Received_XP", 5, 30, 10);
});
scr_perkTriggerAdd(UnknownEnum.Value_3, function(arg0)
{
    with (arg0)
    {
        if (object_exists(minibossTrophy) && can_drop_loot)
        {
            if (object_is(object_index, 3994) || object_is(object_index, 3011))
            {
                with (scr_loot(minibossTrophy, x, y, 100))
                    scr_contract_item_init();
            }
        }
    }
});
scr_perkTriggerAdd(UnknownEnum.Value_9, function(arg0)
{
    var _trophyTypeList = scr_atr("trophyTypeList");
    var _object_name = object_get_name(arg0);
    
    if (ds_list_find_index(_trophyTypeList, _object_name) != -1)
        exit;
    
    ds_list_add(_trophyTypeList, _object_name);
    scr_atr_incr("TrophysRewarded", 1);
    
    if (scr_atr("TrophysRewarded") == 3)
    {
        scr_atr_set("TrophysRewarded", 0);
        scr_atr_incr("TrophysBonus", 1);
        scr_atr_incr("AP", 1);
    }
});
scr_perkTriggerAdd(UnknownEnum.Value_20, function(arg0)
{
    if (object_exists(arg0.minibossTrophy))
        return true;
});

enum UnknownEnum
{
    Value_0,
    Value_3 = 3,
    Value_4,
    Value_7 = 7,
    Value_9 = 9,
    Value_20 = 20
}
