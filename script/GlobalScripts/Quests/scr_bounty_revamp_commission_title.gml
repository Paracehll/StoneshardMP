function scr_bounty_revamp_commission_title()
{
    var _contract = argument[0];
    var _kind = argument[1];
    var _chinese = global.language == 3;
    
    if (_kind == 1)
    {
        var _faction = ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_faction", "Brigand");
        var _faction_name = _faction;
        
        if (_chinese)
        {
            if (_faction == "Brigand")
                _faction_name = "匪徒";
            else if (_faction == "Proselyte")
                _faction_name = "信徒";
            else if (_faction == "Vampire")
                _faction_name = "吸血鬼";
        }
        
        return (_chinese ? "讨伐" : "Hunt ") + _faction_name;
    }
    
    if (_kind == 2)
    {
        var _tier = ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_min_tier", 1);
        return _chinese ? ("讨伐" + string(_tier) + "阶以上敌人") : ("Hunt Tier " + string(_tier) + "+ enemies");
    }
    
    if (_kind == 3)
        return _chinese ? "讨伐首领" : "Hunt a boss";
    
    return "";
}
