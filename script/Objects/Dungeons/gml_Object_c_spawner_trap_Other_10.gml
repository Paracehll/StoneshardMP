event_inherited();
scr_normalizeTileObject();

if (scr_chance_value(chance))
{
    var _randomIndex = irandom_range(0, array_length(trapArray) - 1);
    var _entityID = instance_create_depth(x, y, depth, trapArray[_randomIndex]);
    
    if (is_faction_set_force)
    {
        with (_entityID)
        {
            if (place_meeting(x, y, o_contract_magistrateguard_corpse))
            {
                locate = true;
                is_disarm = true;
                visible = true;
                image_alpha = 1;
                image_index = image_number - 1;
            }
            
            with (o_dungeon_controller)
            {
                var _faction = scr_dungeon_settings_faction_get(settings);
                
                if (_faction == "Undead" || _faction == "Vampire" || _faction == "Brigand")
                    other.faction_key = _faction;
            }
        }
    }
    
    array_push(entitiesIDsArray, _entityID);
    
    with (o_dungeon_controller)
    {
        var _x = other.x div 26;
        var _y = other.y div 26;
        var _room = scr_dungeonGetRoom(_x, _y);
        
        if (!__is_undefined(_room))
        {
            var _localX = _x - _room.X;
            var _localY = _y - _room.Y;
            scr_dungeonTileSetType(_room, _localX, _localY, "TrapActivate");
        }
        else
        {
            __show_debug_message("trap outside the room x:" + string(_x) + " y:" + string(_y));
        }
    }
}
