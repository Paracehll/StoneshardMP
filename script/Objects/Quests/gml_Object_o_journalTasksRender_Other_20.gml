if (instance_exists(bountyAbandonButton))
    instance_destroy(bountyAbandonButton);

bountyAbandonButton = -4;

if (mapButton != -4)
{
    instance_destroy(mapButton);
    mapButton = -4;
}

if (!guiVisible)
{
    contentWidth = 0;
    contentHeight = 0;
    exit;
}

contentWidth = (drawAreaWidth - (contentSpaceX * 2)) * surfaceScale;

if (global.debugQuest)
{
    if (mapButtonDebugNext != -4)
    {
        instance_destroy(mapButtonDebugNext);
        mapButtonDebugNext = -4;
    }
    
    if (mapButtonDebugFail != -4)
    {
        instance_destroy(mapButtonDebugFail);
        mapButtonDebugFail = -4;
    }
    
    if (plusButton != -4)
    {
        instance_destroy(plusButton);
        plusButton = -4;
    }
}

titleHeight = 0;
infoHeight = 0;
descriptionHeight = 0;
targetsHeight = 0;
rewardsHeight = 0;
mapButtonHeight = 0;
title = quest ? questText(ds_map_find_value(map, "Name")) : scr_contract_find_text(ds_map_find_value(map, "contract_id"), 1);
titleHeight = scr_stringGetHeightExt(title, contentWidth, global.f_digits, textScale);
plusButton = scr_guiCreateInteractive(id, 1465, depth - 35, contentWidth, 0);

if (active && !quest)
{
    days = ceil(ds_map_find_value(map, "Contract_Deadline") / 24);
    
    if (global.is_devinfo)
        days = ds_map_find_value(map, "Contract_Deadline");
    
    dangerLevel = scr_globalmapGetDangerLevel(ds_map_find_value(map, "Dungeon_Danger"));
    titleHeight += spaceHeight;
    infoHeight = fontDmgHeight;
}

description = quest ? questText(ds_map_find_value(map, "CurrentDescription")) : scr_parse_name_desc(map, "contract_id");

if (quest && (!is_string(description) || description == "" || description == "N/A") && is_string(ds_map_find_value(map, "CurrentTask")))
{
    var _def = scr_quest_definition_get_task(ds_map_find_value(map, "Name"), ds_map_find_value(map, "CurrentTask"));
    
    if (is_struct(_def) && is_string(_def.description))
    {
        ds_map_set(map, "CurrentDescription", _def.description);
        description = questText(_def.description);
    }
}

if (description != "" && description != "N/A")
{
    scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(149, 121, 106), contentWidth, textScale);
    descriptionHeight = ds_map_find_value(descriptionTextMap, "height") + spaceHeight;
}

if (quest)
    scr_journalGetTargets(targetsList, ds_map_find_value(map, "Tasks"), true, map);
else
    scr_journalGetTargets(targetsList, ds_map_find_value(map, "Targets"), false, map);

targetsHeight = fontDmgHeight * ds_list_size(targetsList);

if (active && !quest)
{
    rewards = ds_map_find_value(map, "Contract_Reward");
    targetsHeight += spaceHeight;
    rewardsHeight = fontDmgHeight + fontDmgHeight;
}

if (active && !(0 || global.playerGridX == -4))
{
    var _taskCoordsArray = scr_journalTaskGetCoords(map, quest);
    var _mapButtonX = drawAreaWidth;
    var _mapButtonY = drawAreaHeight;
    
    with (journal)
    {
        _mapButtonX += rightContainerX;
        _mapButtonY += rightContainerY;
    }
    
    mapButton = scr_guiCreateInteractive(journal, 1201, depth - 1);
    
    with (mapButton)
    {
        gridX = _taskCoordsArray[0];
        gridY = _taskCoordsArray[1];
        scr_guiLayoutOffsetUpdate(id, _mapButtonX - (sprite_width / 2) - other.contentSpaceX, _mapButtonY - (sprite_height / 2) - other.contentSpaceY);
    }
    
    mapButtonHeight = (contentSpaceY + mapButton.sprite_height) * surfaceScale;
    
    if (global.debugQuest)
    {
        mapButtonDebugNext = scr_guiCreateInteractive(journal, 208, depth - 1);
        
        with (mapButtonDebugNext)
        {
            map = other.map;
            scr_guiLayoutOffsetUpdate(id, _mapButtonX - 135 - (sprite_width / 2) - other.contentSpaceX, _mapButtonY - (sprite_height / 2) - other.contentSpaceY);
        }
        
        mapButtonDebugFail = scr_guiCreateInteractive(journal, 159, depth - 1);
        
        with (mapButtonDebugFail)
        {
            map = other.map;
            scr_guiLayoutOffsetUpdate(id, _mapButtonX - 260 - (sprite_width / 2) - other.contentSpaceX, _mapButtonY - (sprite_height / 2) - other.contentSpaceY);
        }
    }
}

contentHeight = titleHeight + infoHeight + lineHeight + descriptionHeight + targetsHeight + rewardsHeight + mapButtonHeight;
var _bounty_journal_button = asset_get_index("scr_bounty_revamp_commission_journal_button");

if (_bounty_journal_button != -1)
    script_execute(_bounty_journal_button);
