event_inherited();
scr_atr_add_simple("arcane_Treatise", 0);
scr_atr_add_simple("pyro_Treatise", 0);
scr_atr_add_simple("geo_Treatise", 0);
scr_atr_add_simple("electro_Treatise", 0);
scr_atr_add_simple("Miracle_Chance", 0);
scr_perkTriggerAdd(UnknownEnum.Value_0, function()
{
    var _miracleBonus = 0;
    var _pyroBonus = 0;
    var _electroBonus = 0;
    var _geoBonus = 0;
    var _arcaneBonus = 0;
    var _schoolPowerBonusRate = 6;
    var _miraclePowerBonusRate = 7.5;
    var _stackSize = 0;
    var _maxStackSize = 4;
    var _pyroArray = [4822, 4823, 4824, 4825];
    var _geoArray = [4826, 4827, 4829, 4830];
    var _electroArray = [7461, 4102, 6292, 3611];
    var _arcaneArray = [4391, 6083, 1002, 7571];
    var _length = array_length(_pyroArray);
    
    for (var _i = 0; _i < _length; _i++)
    {
        var _treatise = _pyroArray[_i];
        
        if (instance_exists(_treatise) || scr_instance_exists_item(_treatise, "count", false, UnknownEnum.Value_4))
        {
            _pyroBonus += _schoolPowerBonusRate;
            _miracleBonus += _miraclePowerBonusRate;
            _stackSize++;
        }
    }
    
    _length = array_length(_geoArray);
    
    for (var _i = 0; _i < _length; _i++)
    {
        var _treatise = _geoArray[_i];
        
        if (instance_exists(_treatise) || scr_instance_exists_item(_treatise, "count", false, UnknownEnum.Value_4))
        {
            _geoBonus += _schoolPowerBonusRate;
            _miracleBonus += _miraclePowerBonusRate;
            _stackSize++;
        }
    }
    
    _length = array_length(_electroArray);
    
    for (var _i = 0; _i < _length; _i++)
    {
        var _treatise = _electroArray[_i];
        
        if (instance_exists(_treatise) || scr_instance_exists_item(_treatise, "count", false, UnknownEnum.Value_4))
        {
            _electroBonus += _schoolPowerBonusRate;
            _miracleBonus += _miraclePowerBonusRate;
            _stackSize++;
        }
    }
    
    _length = array_length(_arcaneArray);
    
    for (var _i = 0; _i < _length; _i++)
    {
        var _treatise = _arcaneArray[_i];
        
        if (instance_exists(_treatise) || scr_instance_exists_item(_treatise, "count", false, UnknownEnum.Value_4))
        {
            _arcaneBonus += _schoolPowerBonusRate;
            _miracleBonus += _miraclePowerBonusRate;
            _stackSize++;
        }
    }
    
    var _miracleLimit = _maxStackSize * _miraclePowerBonusRate;
    var _powerLimit = _maxStackSize * _schoolPowerBonusRate;
    var _miraclePowerResult = min(_miracleBonus, _miracleLimit);
    ds_map_replace(data, "Miracle_Power", _miraclePowerResult);
    ds_map_replace(data, "Pyromantic_Power", min(_pyroBonus, _powerLimit));
    ds_map_replace(data, "Geomantic_Power", min(_geoBonus, _powerLimit));
    ds_map_replace(data, "Electromantic_Power", min(_electroBonus, _powerLimit));
    ds_map_replace(data, "Arcanistic_Power", min(_arcaneBonus, _powerLimit));
    ds_map_replace(data, "Received_XP", min(global.open_spells + global.open_spells_passive, 15));
});
scr_perkTriggerAdd(UnknownEnum.Value_10, function(arg0)
{
    var _key = string(arg0.tag + "_Treatise");
    var _count = scr_atr(_key, 0);
    scr_temp_incr_atr("Miscast_Chance", -1, -4);
    
    if (_count >= 3)
    {
        scr_atr_set_simple(_key, 0);
        scr_atr_incr_simple("Miracle_Chance", 2);
    }
    else
    {
        scr_atr_incr_simple(_key, 1);
    }
});

enum UnknownEnum
{
    Value_0,
    Value_4 = 4,
    Value_10 = 10
}
