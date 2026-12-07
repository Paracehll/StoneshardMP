function scr_bounty_revamp_rank_up()
{
    var _rank_fn = asset_get_index("scr_bounty_shop_get_rank");
    
    if (_rank_fn == -1 || !instance_exists(argument[0]))
        return false;
    
    var _before = script_execute(_rank_fn, argument[1]);
    var _after = script_execute(_rank_fn, argument[2]);
    
    if (_after <= _before)
        return false;
    
    var _cn = ["陌生", "初识", "熟悉", "认可", "友好", "尊敬", "崇敬", "传奇"];
    var _en = ["Unknown", "Acquainted", "Familiar", "Recognized", "Friendly", "Respected", "Revered", "Legendary"];
    scr_actionsLogAddMessage((global.language == 3) ? ("~y~商会声望提升：~/~" + _cn[_after]) : ("~y~Guild Standing increased:~/~ " + _en[_after]));
    return true;
}
