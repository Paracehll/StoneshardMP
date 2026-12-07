event_inherited();

stageGet = function()
{
    var _stage = 3;
    var _contactIndex = scr_globaltile_dungeon_get("contract_map");
    
    if (_contactIndex >= 0)
    {
        var _contractMap = scr_contract_get_map(_contactIndex);
        var _contractStage = scr_contract_get_target(_contractMap, "o_cryptgrimoire", 1);
        _stage -= (__is_undefined(_contractStage) ? 0 : _contractStage);
    }
    
    return max(0, _stage);
};

stage = -1;
stagePrevious = -1;
