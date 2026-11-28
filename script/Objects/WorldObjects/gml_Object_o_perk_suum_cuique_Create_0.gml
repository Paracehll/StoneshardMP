event_inherited();

if (__is_undefined(scr_atr("minibossKilledList")))
    scr_atr_add_list("minibossKilledList", __dsDebuggerListCreate());

scr_perkTriggerAdd(UnknownEnum.Value_5, function(arg0)
{
    var _object_index = arg0.object_index;
    var _name = object_get_name(_object_index);
    var _tier = arg0.Tier;
    scr_psy_change("MoraleSituational", _tier * 3, "perk_suum_cuique");
    scr_psy_change("SanitySituational", _tier * 3, "perk_suum_cuique");
    var _list = scr_atr("minibossKilledList");
    
    if (ds_list_size(_list) < 15)
    {
        if (ds_list_find_index(_list, _name) == -1)
        {
            scr_atr_incr("Received_XP", 1);
            ds_list_add(_list, _name);
        }
    }
});
scr_perkTriggerAdd(UnknownEnum.Value_6, function(arg0)
{
    scr_atr_incr("ReputationGainGlobal", 10);
    scr_atr_incr("AP", 2);
});
scr_perkTriggerAdd(UnknownEnum.Value_0, function()
{
    var _isRevengeTarget = false;
    var _hostileEnemyCount = 0;
    
    with (o_enemy)
    {
        if (state == "attack")
            _hostileEnemyCount++;
        
        if (visible && (isMiniboss || isBoss || _hostileEnemyCount >= 5))
        {
            _isRevengeTarget = true;
            break;
        }
    }
    
    if (_isRevengeTarget)
    {
        with (o_enemy)
            scr_temp_incr_atr("Damage_Received", 1.5 * ds_list_size(scr_atr("minibossKilledList")), 1, id, id);
    }
});

enum UnknownEnum
{
    Value_0,
    Value_5 = 5,
    Value_6
}
