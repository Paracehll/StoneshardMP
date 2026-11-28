function scr_villagePanicOn()
{
    if (scr_globaltile_get("NPCPanicState") != -4)
    {
        scr_globaltile_set("NPCPanicState", "panic");
        
        with (o_NPC)
        {
            if (is_simple)
                is_neutral = false;
        }
    }
}

function scr_villagePanicOff()
{
    if (scr_globaltile_get("NPCPanicState") != -4 || scr_is_brynn())
    {
        scr_globaltile_set("NPCPanicState", "cheel");
        
        with (o_NPC)
        {
            scr_delete_from_enemy_list("Player");
            is_player_enemy = false;
            target = -4;
            
            if (state != "work" && state != "KO" && state != "transition")
            {
                state = "idle";
                scr_update_FSM_NPC();
                state = "move_to_work";
            }
            
            is_neutral = true;
            last_attacker = -4;
        }
    }
}

function scr_villagePanicGet()
{
    return scr_globaltile_get("NPCPanicState") == "panic";
}

function scr_villagePanicPreOff()
{
    if (scr_isSafeLocation() && !instance_exists(o_db_crime))
    {
        var _enemy_count = 0;
        
        with (o_enemy)
        {
            if (id != other.id)
            {
                if (!is_o_NPC_ancestor)
                {
                    if (!object_is_ancestor(object_index, o_bird_parent) && !object_is_ancestor(object_index, o_Hive))
                    {
                        _enemy_count++;
                        break;
                    }
                }
                else if (!is_neutral && is_player(target))
                {
                    _enemy_count++;
                    break;
                }
            }
        }
        
        if (!_enemy_count)
            scr_villagePanicOff();
    }
}

function scr_villageTeleportToJail()
{
    var _owner = scr_glmap_getOwnerLocation();
    var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
    global.position_tag = "crime";
    scr_delete_item_crime();
    var _jail_loot = __dsDebuggerListCreate();
    scr_save_item(_jail_loot, o_inventory.id, false, false);
    scr_globaltile_set_list("jail_loot", _jail_loot, _owner.x, _owner.y);
    
    with (o_inv_slot)
    {
        if (owner == o_inventory.id)
            scr_item_destroy(id, false);
    }
    
    with (o_weapon_slot_parent)
        children = -4;
    
    with (o_inventory)
    {
        with (scr_equip("Shackles", UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", 100);
    }
    
    var _jailTime = scr_globalFraction(_faction, "Crime Status");
    scr_globaltile_set("playerInJailTime", _jailTime, _owner.x, _owner.y);
    scr_globaltile_set("playerInJailTimeMax", _jailTime, _owner.x, _owner.y);
    scr_globaltile_set("playerInJail", true, _owner.x, _owner.y);
    scr_lifeParamsUpdate(100, 0, 0, 1, 0, 1, 0, 0, 1, 1);
    scr_globalFractionSetCrime(_faction, 0, 0, 0);
    var _jail = scr_globaltile_get("jail");
    jailSetCoords(_jail);
    scr_locationRoomDelete(scr_locationGenerateTag(global.playerGridX, global.playerGridY), scr_locationRoomGenerateTagRoom(__asset_get_index(_jail)));
    scr_smoothRoomChange(__asset_get_index(_jail), [4]);
}

function scr_villagePunishPayFee()
{
    var _owner = scr_glmap_getOwnerLocation();
    var _fraction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
    
    with (o_player)
        is_surrender = false;
    
    var _penalty = scr_globalFraction(_fraction, "Penalty");
    scr_characterStatsUpdateAdd("spentFines", _penalty);
    scr_gold_write_off(_penalty);
    scr_globalFractionSetCrime(_fraction, 0, 0, 0);
    scr_delete_item_crime();
    scr_globalFraction(_fraction, "Attack_Count", 0);
    scr_villagePanicOff();
}

function scr_villagePunishGotoJail()
{
    var _owner = scr_glmap_getOwnerLocation();
    var _fraction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
    
    with (o_player)
        is_surrender = false;
    
    scr_villageTeleportToJail();
    scr_globalFraction(_fraction, "Attack_Count", 0);
    scr_villagePanicOff();
}

function scr_villagePunishEscape()
{
    var _owner = scr_glmap_getOwnerLocation();
    var _fraction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
    
    with (owner)
        scr_npc_transition_to_enemy();
    
    scr_globalFraction(_fraction, "Crime_State", 2);
    scr_globalFractionSetCrime(_fraction, scr_globalFraction(_fraction, "Crime Status"), -7000, 0, "escape");
}

function scr_villagePunishIsAllowedRoom()
{
    if (room == r_OakenGrove || room == r_CoalBurners || room == r_RottenWillowInn)
        return false;
    
    return true;
}

function scr_villagePunishChosen()
{
    var _owner = scr_glmap_getOwnerLocation();
    var _fraction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
    
    switch (other.line_story)
    {
        case 2:
            var _penalty = scr_globalFraction(_fraction, "Penalty");
            scr_characterStatsUpdateAdd("spentFines", _penalty);
            scr_gold_write_off(_penalty);
            scr_globalFractionSetCrime(_fraction, 0, 0, 0);
            scr_delete_item_crime();
            scr_globalFraction(_fraction, "Attack_Count", 0);
            scr_villagePanicOff();
            
            with (o_player)
                is_surrender = false;
            
            break;
        
        case 3:
            with (o_player)
                is_surrender = false;
            
            scr_villageTeleportToJail();
            scr_globalFraction(_fraction, "Attack_Count", 0);
            scr_villagePanicOff();
            break;
        
        case 4:
            with (owner)
                scr_npc_transition_to_enemy();
            
            scr_globalFraction(_fraction, "Crime_State", 2);
            scr_globalFractionSetCrime(_fraction, scr_globalFraction(_fraction, "Crime Status"), -7000, 0, "escape");
            break;
    }
    
    if (other.line_story != 5 && other.line_story != 9)
        other.line_story = 1;
}

function scr_delete_item_crime()
{
    with (o_inv_slot)
    {
        if (ds_map_find_value(data, "HasOwner") == UnknownEnum.Value_2)
            scr_item_destroy(id, false);
    }
    
    with (o_weapon_loot)
    {
        if (ds_map_find_value(data, "HasOwner") == UnknownEnum.Value_2)
            instance_destroy();
    }
    
    with (o_loot_gold)
    {
        if (ds_map_find_value(data, "HasOwner") == UnknownEnum.Value_2)
            instance_destroy();
    }
    
    var _bag_array = [4771, 954];
    var _length = array_length(_bag_array);
    
    for (var i = 0; i < _length; i++)
    {
        with (_bag_array[i])
        {
            var _loot_list = ds_map_find_value(data, "lootList");
            var _size = ds_list_size(_loot_list);
            var j = _size - 1;
            
            while (j >= 0)
            {
                var _loot = ds_list_find_value(_loot_list, j);
                var _data = ds_list_find_value(_loot, 1);
                
                if (ds_map_find_value(_data, "HasOwner") == UnknownEnum.Value_2)
                {
                    _loot = __dsDebuggerListDestroy(_loot);
                    ds_list_delete(_loot_list, j);
                }
                else
                {
                    var _backpack_list = ds_map_find_value(_data, "lootList");
                    
                    if (!__is_undefined(_backpack_list))
                    {
                        var _backpack_list_size = ds_list_size(_backpack_list);
                        var k = _backpack_list_size - 1;
                        
                        while (k >= 0)
                        {
                            var _backpack_loot = ds_list_find_value(_backpack_list, k);
                            var _backpack_loot_data = ds_list_find_value(_backpack_loot, 1);
                            
                            if (ds_map_find_value(_backpack_loot_data, "HasOwner") == UnknownEnum.Value_2)
                            {
                                _backpack_loot = __dsDebuggerListDestroy(_backpack_loot);
                                ds_list_delete(_backpack_list, k);
                            }
                            
                            k--;
                        }
                    }
                }
                
                j--;
            }
        }
    }
}

function scr_village_steal_loot(arg0 = false)
{
    if (arg0)
    {
        with (item)
            scr_npc_catch_stealer();
        
        scr_allturn();
        exit;
    }
    
    with (item)
        scr_item_destroy(id, false);
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
