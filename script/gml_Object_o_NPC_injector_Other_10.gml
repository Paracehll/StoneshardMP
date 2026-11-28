event_inherited();
var _contractMap = scr_globaltile_dungeon_get("contract_map");

if (_contractMap >= 0)
    _contractMap = scr_contract_get_map(_contractMap);
else
    exit;

var _npc_object = ds_map_find_value_ext(_contractMap, "Save_NPC", -4);

if (_npc_object != -4)
{
    var _entityID = scr_enemy_create(x, y, __asset_get_index(_npc_object), false);
    
    with (_entityID)
    {
        ai_script = scr_enemy_choose_state_npc_prey;
        var _name = name;
        var _desc = desc;
        scr_param("Generic NPC");
        name = _name;
        desc = _desc;
        is_quest = true;
        
        with (o_skill_passive)
        {
            if (owner == other.id)
                instance_destroy();
        }
        
        __dsDebuggerListClear(pass_skill);
        fight_sprite = -4;
        skill_id_name = [];
    }
    
    array_push(entitiesIDsArray, _entityID);
}
