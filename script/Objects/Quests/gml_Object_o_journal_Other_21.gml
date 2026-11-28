var _leftContainerWidth = leftContainerWidth;
var _leftContainerHeight = leftContainerHeight;
var _rightContainerWidth = rightContainerWidth;
var _rightContainerHeight = rightContainerHeight - 14;
scr_guiContainerChildrenSpaceUpdate(leftContainer, 0, -1);
scr_guiContainerVisibleAreaUpdate(leftContainer, _leftContainerWidth, _leftContainerHeight);
var _followersList = global.caravanFollowersList;
var _followersListSize = ds_list_size(_followersList);

for (var _i = 0; _i < _followersListSize; _i++)
{
    var _followerDataMap = ds_list_find_value(global.caravanFollowersList, _i);
    
    with (scr_guiCreateContainer(leftContainer, 471, depth - 2))
    {
        var _nameIndex = ds_map_find_value_ext(_followerDataMap, "name_index", -1);
        var _occupationKey = ds_map_find_value_ext(_followerDataMap, "occupation_key", "N/A");
        var _avatarName = ds_map_find_value_ext(_followerDataMap, "avatar_name", "N/A");
        key = ds_map_find_value_ext(_followerDataMap, "npc_key", "N/A");
        loyalty = ds_map_find_value_ext(_followerDataMap, "loyalty", 0);
        objectIndex = __asset_get_index(key);
        
        with (objectIndex)
        {
            if (_nameIndex == -1)
            {
                _nameIndex = name_index;
                ds_map_set(_followerDataMap, "name_index", _nameIndex);
            }
            
            if (_occupationKey == "N/A")
            {
                _occupationKey = occupation;
                ds_map_set(_followerDataMap, "occupation_key", _occupationKey);
            }
            
            if (_avatarName == "N/A")
            {
                _avatarName = sprite_get_name(avatar);
                ds_map_set(_followerDataMap, "avatar_name", _avatarName);
            }
        }
        
        name = ds_list_find_value_ext(global.npc_constant_name, _nameIndex, "N/A");
        occupation = ds_map_find_value_ext(global.npc_info, _occupationKey, "N/A");
        avatar = sprite_get_index(_avatarName, 6785);
        
        with (scr_guiCreateInteractive(id, 1948, depth - 3, 45, 44))
        {
            loyalty = other.loyalty;
            event_user(0);
        }
        
        var _perksList = ds_map_find_value(_followerDataMap, "perk_list");
        var _perksListSize = ds_list_size(_perksList);
        
        if (_perksListSize > 0)
        {
            for (var _j = 0; _j < _perksListSize; _j++)
            {
                var _perkDataMap = ds_list_find_value(_perksList, _j);
                var _perkKey = ds_map_find_value(_perkDataMap, "perk_id");
                var _perkKD = ds_map_find_value(_perkDataMap, "perk_kd");
                
                with (scr_guiCreateInteractive(perksContainer, 3415, depth - 3))
                {
                    perkSpriteIndex = __asset_get_index("s_Fperk_" + _perkKey);
                    perkSpriteIndex = (perkSpriteIndex == -1) ? s_skills_curse : perkSpriteIndex;
                    key = _perkKey;
                    kd = _perkKD;
                    modifiersArray = scr_caravanFollowerPerksGetModifiers(_perkKey);
                    perkIsOpen = scr_caravanFollowerPerksIsOpen(_perkKey, other.loyalty, _j);
                    
                    if (!perkIsOpen)
                    {
                        if (_j == 2)
                            perkOpenText = ds_list_find_value_ext(global.caravan_other_text, 2, "N/A");
                        else
                            perkOpenText = ds_list_find_value_ext(global.caravan_other_text, 3, "N/A");
                    }
                    
                    scr_guiSizeUpdate(id, sprite_width, sprite_height);
                    scr_guiLayoutOffsetUpdate(id, floor(sprite_width / 2), floor(sprite_height / 2));
                }
            }
        }
        
        event_user(15);
    }
}

if (_followersListSize < 3)
{
    _followersListSize = 3 - _followersListSize;
    
    for (var _i = 0; _i < _followersListSize; _i++)
    {
        with (scr_guiCreateSimple(leftContainer, 931, depth - 3))
        {
            sprite_index = s_caravanFollowerCard;
            image_index = 0;
            image_speed = 0;
            guiVisibility = true;
            scr_guiVisibleUpdate(id, guiVisibility);
            scr_guiSizeUpdate(id, sprite_width, sprite_height);
        }
    }
}

drawRightTrackHorizontal = true;
scr_guiContainerLayoutTypeUpdate(rightContainer, 1);
scr_guiContainerVisibleAreaUpdate(rightContainer, _rightContainerWidth, _rightContainerHeight);
scr_guiContainerSpaceUpdate(rightContainer, 3, 0, 3, 0);
scr_guiContainerChildrenSpaceUpdate(rightContainer, 36, 0);

with (scr_guiCreateContainer(rightContainer, 475, depth - 1))
    event_user(0);

with (scr_guiCreateContainer(rightContainer, 855, depth - 1))
    event_user(0);

with (scr_guiCreateContainer(rightContainer, 8422, depth - 1))
    event_user(0);

with (scr_guiCreateContainer(rightContainer, 2327, depth - 1))
    event_user(0);

if (global.journalMode == 0)
    scr_guiInteractiveStateRemove(357, 2, 4);
