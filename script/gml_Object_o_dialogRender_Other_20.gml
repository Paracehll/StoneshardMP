event_inherited();
contentWidth = (drawAreaWidth - (contentSpaceX * 2)) * surfaceScale;
var _monologue = dialogContainer.is_monologue;
alarm[0] = 5;
firstSpeaker = dialogContainer.owner;
secondSpeaker = instance_find(o_player, 0);

if (_monologue)
{
    firstSpeakerAvatar = dialogContainer.avatar;
    firstSpeakerName = scr_id_get_name(dialogContainer);
    firstSpeakerNameColor = scr_dialog_get_name_color(dialogContainer);
}
else
{
    firstSpeakerAvatar = dialogContainer.avatar;
    secondSpeakerAvatar = secondSpeaker.avatar;
    firstSpeakerName = dialogContainer.name;
    secondSpeakerName = scr_id_get_name(secondSpeaker);
    firstSpeakerNameColor = scr_dialog_get_name_color(firstSpeaker, firstSpeakerAvatar);
    secondSpeakerNameColor = scr_dialog_get_name_color(secondSpeaker, secondSpeakerAvatar);
}

if (!_monologue)
{
    historyTextWidth = contentWidth - historyNameWidth - historySpaceX;
    var _historyPlainTextListSize = ds_list_size(historyPlainTextList);
    
    for (var _i = 0; _i < _historyPlainTextListSize; _i++)
    {
        var _isPlayer = scr_isNumberEven(_i + 1);
        var _historyPlainText = ds_list_find_value(historyPlainTextList, _i);
        var _colorTextMap = __dsDebuggerMapCreate();
        var _textColor = _isPlayer ? 16777215 : make_colour_rgb(149, 121, 106);
        scr_colorTextCreate(_colorTextMap, _historyPlainText, _textColor, historyTextWidth, textScale);
        ds_list_add(historyColorTextList, _colorTextMap);
    }
    
    __dsDebuggerListClear(historyPlainTextList);
    historyHeight = 0;
    var _historyColorTextListSize = ds_list_size(historyColorTextList);
    
    for (var _i = 0; _i < _historyColorTextListSize; _i++)
    {
        var _colorTextMap = ds_list_find_value(historyColorTextList, _i);
        historyHeight += (ds_map_find_value(_colorTextMap, "height") + historySpaceY);
    }
    
    contentHeight += historyHeight;
}

if (!_monologue)
{
    with (dialogContainer.scrollbar)
    {
        resetOffset = other.contentHeight / other.surfaceScale;
        reset = true;
    }
}

speakerTextWidth = contentWidth - portraitWidth - speakerSpaceX;
speakerPlainText = dialogContainer.text;
speakerTextLengthMax = string_length(speakerPlainText);
scr_colorTextCreate(speakerTextMap, speakerPlainText, make_colour_rgb(149, 121, 106), speakerTextWidth, textScale);
speakerTextLength = speakerTextLengthMax;
speakerTextAlpha = 0;
firstSpeakerHeight = max(portraitHeight, fontDmgHeight + speakerSpaceY + ds_map_find_value(speakerTextMap, "height")) + (2 * surfaceScale);
contentHeight += firstSpeakerHeight;
var _buttonsWidthMax = (contentWidth - speakerSpaceX - portraitWidth - speakerSpaceX) / surfaceScale;

with (buttonsContainer)
{
    for (var _i = 0; _i < guiChildrenCount; _i++)
    {
        with (ds_list_find_value(guiChildrenList, _i))
        {
            is_activate = false;
            textWidthMax = _buttonsWidthMax - (textSpaceX * 2);
            textAlpha = 0;
            image_alpha = 0;
            event_user(15);
        }
    }
    
    scr_guiContainerLayoutUpdate(id);
}

scr_guiLayoutOffsetUpdate(buttonsContainer, (contentX + speakerSpaceX + portraitWidth + speakerSpaceX) / surfaceScale, (contentY + contentHeight) / surfaceScale);

if (!_monologue)
{
    secondSpeakerHeight = max(portraitHeight, buttonsContainer.guiHeight * surfaceScale);
    contentHeight += secondSpeakerHeight;
}
