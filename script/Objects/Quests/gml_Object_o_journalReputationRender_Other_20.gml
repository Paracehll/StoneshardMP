contentWidth = (drawAreaWidth - (contentSpaceX * 2)) * surfaceScale;
reputation = scr_globaltile_reputation_get(globalX, globalY);
repTierKey = scr_settlementReputationTierGet(reputation);
repTierKeyNext = array_get_ext(repTiersOrderArray, scr_array_get_index(repTiersOrderArray, repTierKey) + 1, "N/A");
repTierProgress = scr_settlementReputationTierGetProgress(repTierKey, reputation);
factionKey = scr_globaltile_get("Fraction", globalX, globalY);
repLogDataList = scr_globaltile_get("reputationLogList", globalX, globalY, -1);
locationIcon = __asset_get_index("s_journal_rep_icon_" + locationKey);

if (locationIcon == -1)
{
    locationIconWidth = 0;
    locationIconHeight = 0;
}
else
{
    locationIconWidth = (sprite_get_width(locationIcon) + 2) * surfaceScale;
    locationIconHeight = sprite_get_height(locationIcon) * surfaceScale;
}

locationFlag = __asset_get_index("s_journal_rep_flag_" + locationKey);
locationFlagWidth = 0;
locationFlagHeight = 0;

if (locationFlag == -1)
{
    locationFlagWidth = 0;
    locationFlagHeight = 0;
}
else
{
    locationFlagWidth = sprite_get_width(locationFlag) * surfaceScale;
    locationFlagHeight = sprite_get_height(locationFlag) * surfaceScale;
}

locationTitle = scr_stringTransform(ds_map_find_value(global.location_titles, locationKey), true);
locationTitleWidthMax = titleWidth - locationIconWidth;
locationTitleWidth = scr_stringGetWidthExt(locationTitle, locationTitleWidthMax, global.f_digits, textScale);
locationTitleHeight = scr_stringGetHeightExt(locationTitle, locationTitleWidthMax, global.f_digits, textScale);
titleHeight = locationTitleHeight + (spaceHeight / 2) + locationFlagHeight;
var _pointsToPixel = 22.22222222222222;
repTiersWidthArray = [];
progressbarBgWidth = 0;
var _repTiersOrderArray = scr_settlementReputationGetTiersOrder();
var _repTiersOrderArrayLength = array_length(_repTiersOrderArray);

for (var _i = 0; _i < _repTiersOrderArrayLength; _i++)
{
    var _tierKey = _repTiersOrderArray[_i];
    var _tierRangeArray = scr_settlementReputationTierGetRange(_tierKey);
    var _tierWidth = floor((_tierRangeArray[1] - _tierRangeArray[0]) / _pointsToPixel) * surfaceScale;
    array_push(repTiersWidthArray, _tierWidth);
    progressbarBgWidth += (_tierWidth + (1 * surfaceScale * ((_i + 1) != _repTiersOrderArrayLength)));
}

progressbarBgHeight = sprite_get_height(s_journal_rep_progressbar_bg_repeat) * surfaceScale;
progressbarWidth = progressbarBgWidth + (progressbarBgOffset * 2);
progressbarHeight = sprite_get_height(s_journal_rep_progressbar_frame_repeat) * surfaceScale;
var _crimeState = scr_globalFraction(factionKey, "Crime_State");
var _repPerksArray = -4;
var _repPerksArrayLength = 0;
var _repPerksNextArray = -4;
var _repPerksNextArrayLength = 0;
var _repCrimesArray = -4;
var _repCrimesArrayLength = 0;

if (_crimeState == 0)
{
    _repPerksArray = scr_settlementReputationTierGetPerks(locationKey, repTierKey);
    _repPerksArrayLength = array_length(_repPerksArray);
    
    if (repTierKeyNext != "N/A")
    {
        _repPerksNextArray = array_difference(_repPerksArray, scr_settlementReputationTierGetPerks(locationKey, repTierKeyNext));
        _repPerksNextArrayLength = array_length(_repPerksNextArray);
    }
}
else
{
    _repPerksArray = ["hostilePopulace"];
    
    if (_crimeState == 1)
        _repCrimesArray = ["wanted"];
    else
        _repCrimesArray = ["deadOrAlive"];
    
    _repPerksArrayLength = 1;
    _repCrimesArrayLength = 1;
}

var _modifiersContainerLeft = scr_guiCreateContainer(id, 85, depth, 0, 0, 1);
var _modifiersContainerRight = scr_guiCreateContainer(id, 85, depth, 0, 0, 1);
scr_guiContainerSizeMaxUpdate(_modifiersContainerLeft, progressbarWidth / surfaceScale);
scr_guiContainerChildrenSpaceUpdate(_modifiersContainerLeft, 3, 3);
scr_guiContainerSizeMaxUpdate(_modifiersContainerRight, progressbarWidth / surfaceScale);
scr_guiContainerChildrenSpaceUpdate(_modifiersContainerRight, 3, 3);

if (_repPerksArrayLength || _repPerksNextArrayLength || _repCrimesArrayLength)
{
    var _perkFrame = 6965;
    var _perkFrameWidth = sprite_get_width(_perkFrame);
    var _perkFrameHeight = sprite_get_height(_perkFrame);
    var _perksOffsetLeft = floor(_perkFrameWidth / 2);
    var _perksOffsetTop = floor(_perkFrameHeight / 2);
    
    for (var _i = 0; _i < _repPerksArrayLength; _i++)
    {
        var _perk = scr_journalRepPerkCreate(_modifiersContainerLeft, _perksOffsetLeft, _perksOffsetTop, _repPerksArray[_i], locationKey);
        scr_guiSizeUpdate(_perk, _perkFrameWidth, _perkFrameHeight);
    }
    
    for (var _i = 0; _i < _repCrimesArrayLength; _i++)
    {
        var _crime = scr_journalRepCrimeCreate(_modifiersContainerLeft, _perksOffsetLeft, _perksOffsetTop, _repCrimesArray[_i], factionKey);
        scr_guiSizeUpdate(_crime, _perkFrameWidth, _perkFrameHeight);
    }
    
    for (var _i = 0; _i < _repPerksNextArrayLength; _i++)
    {
        var _perk = scr_journalRepPerkCreate(_modifiersContainerRight, _perksOffsetLeft, _perksOffsetTop, _repPerksNextArray[_i], locationKey, 1);
        scr_guiSizeUpdate(_perk, _perkFrameWidth, _perkFrameHeight);
    }
    
    scr_guiContainerLayoutUpdate(_modifiersContainerLeft);
    scr_guiContainerLayoutUpdate(_modifiersContainerRight);
    var _modifiersContainerLeftHeight = _modifiersContainerLeft.guiHeight;
    var _modifiersContainerRightHeight = _modifiersContainerRight.guiHeight;
    perksHeight = max(_modifiersContainerLeftHeight, _modifiersContainerRightHeight) * surfaceScale;
    perksDrawLine = _modifiersContainerLeftHeight > 0 && _modifiersContainerRightHeight > 0;
}
else
{
    perksHeight = 0;
    perksDrawLine = false;
}

repTierName = scr_stringTransform(scr_actionsLogGetWord(repTierKey), true);
repTierColor = scr_settlementReputationTierGetColor(repTierKey);

if (repTierKeyNext == "N/A")
{
    repTierNameNext = "N/A";
    repTierNameNextColor = 16777215;
}
else
{
    repTierNameNext = scr_stringTransform(scr_actionsLogGetWord(repTierKeyNext), true);
    repTierColorNext = scr_settlementReputationTierGetColor(repTierKeyNext);
}

repTierNameHeight = fontDmgHeight + ((perksHeight > 0) ? spaceHeight : (spaceHeight / 2));
var _situationsContainer = scr_guiCreateContainer(id, 85, depth, 0, 0, 1);
scr_guiContainerSizeMaxUpdate(_situationsContainer, progressbarWidth / surfaceScale);
scr_guiContainerChildrenSpaceUpdate(_situationsContainer, 3, 3);
var _situationsKeysArray = scr_globaltile_situations_get(globalX, globalY, !scr_caravanUpgradeIsOpen("Info"));
var _situationsKeysArrayLength = array_length(_situationsKeysArray);

if (_situationsKeysArrayLength > 0)
{
    var _situationFrame = 15646;
    var _situationFrameWidth = sprite_get_width(_situationFrame);
    var _situationFrameHeight = sprite_get_height(_situationFrame);
    var _situationsOffsetLeft = floor(_situationFrameWidth / 2);
    var _situationsOffsetTop = floor(_situationFrameHeight / 2);
    
    for (var _i = 0; _i < _situationsKeysArrayLength; _i++)
    {
        var _situation = scr_journalRepSituationCreate(_situationsContainer, _situationsOffsetLeft, _situationsOffsetTop, _situationsKeysArray[_i]);
        scr_guiSizeUpdate(_situation, _situationFrameWidth, _situationFrameHeight);
    }
    
    scr_guiContainerLayoutUpdate(_situationsContainer);
    situationsWidth = _situationsContainer.guiWidth;
    situationsHeight = _situationsContainer.guiHeight * surfaceScale;
    progressbarHeight += (spaceHeight / 2);
}
else
{
    situationsHeight = 0;
}

progressWidth = progressbarWidth;
progressHeight = perksHeight + repTierNameHeight + progressbarHeight + situationsHeight;
var _spaceBetween = (contentWidth - (titleWidth + progressbarWidth)) / 3;
titleOffsetX = contentX + _spaceBetween;
titleOffsetY = contentY;
progressOffsetX = titleOffsetX + titleWidth + _spaceBetween;
progressOffsetY = 10 * surfaceScale;

with (scr_guiCreateInteractive(id, 3877, depth - 1, (progressOffsetX + progressbarBgOffset) / surfaceScale, (progressOffsetY + perksHeight + repTierNameHeight + progressbarBgOffset) / surfaceScale))
{
    image_xscale = other.progressbarBgWidth / other.surfaceScale;
    image_yscale = other.progressbarBgHeight / other.surfaceScale;
}

scr_guiLayoutOffsetUpdate(_modifiersContainerLeft, progressOffsetX / surfaceScale, progressOffsetY / surfaceScale);
scr_guiLayoutOffsetUpdate(_modifiersContainerRight, ((progressOffsetX + progressWidth) / surfaceScale) - _modifiersContainerRight.guiWidth, progressOffsetY / surfaceScale);
scr_guiLayoutOffsetUpdate(_situationsContainer, ((progressOffsetX + progressWidth) / surfaceScale) - _situationsContainer.guiWidth, (progressOffsetY + perksHeight + repTierNameHeight + progressbarHeight) / surfaceScale);
contentHeight += (max(titleHeight, progressHeight) + (spaceHeight * 2));
scr_colorTextCreate(descriptionTextMap, ds_map_find_value(global.location_descriptions, locationKey), make_colour_rgb(149, 121, 106), contentWidth, textScale, global.f_dmg);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height") + (spaceHeight * 2);
contentHeight += descriptionHeight;
repLogTitle = ds_list_find_value(global.rep_other, 2);
repLogTitleHeight = scr_stringGetHeightExt(repLogTitle, contentWidth, global.f_digits, textScale);
contentHeight += (repLogTitleHeight + lineHeight);
__dsDebuggerListClear(repLogList);

if (repLogDataList != -1)
{
    var _repLogDataListSize = ds_list_size(repLogDataList);
    var _i = _repLogDataListSize - 1;
    
    while (_i >= 0)
    {
        var _repLogDataMap = ds_list_find_value(repLogDataList, _i);
        
        if (__is_undefined(_repLogDataMap) || !ds_exists(_repLogDataMap, ds_type_map))
        {
        }
        else
        {
            var _repLog = scr_settlementReputationLogGenerate(_repLogDataMap);
            var _repLogReputation = ds_map_find_value_ext(_repLogDataMap, "reputation", 0);
            var _repLogColor = (_repLogReputation >= 0) ? make_colour_rgb(114, 222, 142) : make_colour_rgb(197, 92, 92);
            var _repLogHeight = scr_stringGetHeightExt(_repLog, contentWidth, global.f_dmg, textScale);
            ds_list_add(repLogList, _repLog, _repLogColor, _repLogHeight);
            contentHeight += _repLogHeight;
        }
        
        _i--;
    }
}
else
{
    var _repLog = ds_map_find_value(global.rep_history, "no_history");
    var _repLogColor = make_colour_rgb(157, 154, 154);
    var _repLogHeight = scr_stringGetHeightExt(_repLog, contentWidth, global.f_dmg, textScale);
    ds_list_add(repLogList, _repLog, _repLogColor, _repLogHeight);
    contentHeight += _repLogHeight;
}
