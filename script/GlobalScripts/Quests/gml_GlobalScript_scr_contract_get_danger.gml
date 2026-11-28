function scr_contract_get_danger(arg0)
{
    var _danger = scr_contract_get(arg0, "Dungeon_Danger");
    var _danger_ico = "֎֎֎֎";
    
    if (_danger == 1)
        _danger_ico = "֎";
    else if (_danger == 2)
        _danger_ico = "֎֎";
    else if (_danger == 3)
        _danger_ico = "֎֎֎";
    
    return _danger_ico;
}
