var _offsetY = 0;
var _locationTitleOffsetX = max(0, (titleWidth - (locationIconWidth + locationTitleWidth)) / 2);
var _locationFlagOffsetX = max(0, (titleWidth - locationFlagWidth) / 2);

if (locationIcon != -1)
    draw_sprite_ext(locationIcon, 0, titleOffsetX + _locationTitleOffsetX, titleOffsetY + _offsetY + (locationTitleHeight / 2), surfaceScale, surfaceScale, 0, c_white, 1);

scr_drawTextExt(titleOffsetX + _locationTitleOffsetX + locationIconWidth + (locationTitleWidth / 2), titleOffsetY + _offsetY, locationTitle, 16777215, locationTitleWidthMax, 1, 0, global.f_digits, textScale);
_offsetY += (locationTitleHeight + (spaceHeight / 2));

if (locationFlag != -1)
{
    draw_sprite_ext(locationFlag, 0, titleOffsetX + _locationFlagOffsetX, titleOffsetY + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
    _offsetY += locationFlagHeight;
}

_offsetY = 0;

if (perksHeight)
{
    if (perksDrawLine)
        draw_sprite_ext(s_journal_perks_line, 0, progressOffsetX, (progressOffsetY + (perksHeight / 2)) - (1 * surfaceScale), progressWidth, surfaceScale, 0, c_white, 1);
    
    _offsetY += perksHeight;
}

var _colon = scr_actionsLogGetSymbol("colon");
var _space = scr_actionsLogGetSpace();
var _tiersX = progressOffsetX;
var _tiersY = progressOffsetY + _offsetY + ((perksHeight > 0) ? (spaceHeight / 2) : 0);
scr_draw_text_doublecolor(_tiersX, _tiersY, ds_list_find_value(global.rep_other, 1) + _colon + _space, repTierName, 16777215, repTierColor, 0, 0, textScale);

if (repTierNameNext != "N/A")
    scr_draw_text_doublecolor(_tiersX + progressWidth, _tiersY, ds_list_find_value(global.rep_other, 4) + _colon + _space, repTierNameNext, 16777215, repTierColorNext, 2, 0, textScale);

_offsetY += repTierNameHeight;
var _progressbarBgX = progressOffsetX + progressbarBgOffset;
var _progressbarBgY = progressOffsetY + progressbarBgOffset;
var _lineOffsetX = 0;
var _repTiersOrderArray = scr_settlementReputationGetTiersOrder();
var _repTiersOrderArrayLength = array_length(_repTiersOrderArray);
draw_sprite_ext(s_journal_rep_progressbar_bg_repeat, 0, _progressbarBgX, _progressbarBgY + _offsetY, progressbarBgWidth, surfaceScale, 0, c_white, 1);
draw_sprite_ext(s_journal_rep_progressbar_bg_start, 0, _progressbarBgX, _progressbarBgY + _offsetY, surfaceScale, surfaceScale, 0, c_blue, 1);
draw_sprite_ext(s_journal_rep_progressbar_bg_end, 0, _progressbarBgX + progressbarBgWidth, _progressbarBgY + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);

for (var _i = 0; _i < (_repTiersOrderArrayLength - 1); _i++)
{
    var _tierWidth = repTiersWidthArray[_i];
    draw_sprite_ext(s_journal_rep_progressbar_bg_line, 0, _progressbarBgX + _lineOffsetX + _tierWidth, _progressbarBgY + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
    _lineOffsetX += (_tierWidth + (1 * surfaceScale));
}

_lineOffsetX = 0;

for (var _i = 0; _i < _repTiersOrderArrayLength; _i++)
{
    var _tierKey = _repTiersOrderArray[_i];
    var _tierProgress = scr_settlementReputationTierGetProgress(_tierKey, reputation) / 100;
    var _tierWidth = repTiersWidthArray[_i];
    var _tierWidthProgress = ceil(_tierWidth * _tierProgress);
    
    if (_tierProgress > 0)
    {
        draw_sprite_ext(s_journal_rep_progressbar_repeat, _i, _progressbarBgX + _lineOffsetX, _progressbarBgY + _offsetY, _tierWidthProgress, surfaceScale, 0, c_white, 1);
        
        if (_i != 0)
            draw_sprite_ext(s_journal_rep_progressbar_limit, _i - 1, _progressbarBgX + _lineOffsetX, _progressbarBgY + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
    }
    
    if (_tierProgress > 0 && _tierProgress < 1)
        draw_sprite_ext(s_journal_rep_progressbar_light, _i, _progressbarBgX + _lineOffsetX + _tierWidthProgress, _progressbarBgY + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
    
    _lineOffsetX += (_tierWidth + (1 * surfaceScale));
}

if (reputation > 0)
    draw_sprite_ext(s_journal_rep_progressbar_start, 0, _progressbarBgX, _progressbarBgY + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);

if (reputation >= 6000)
    draw_sprite_ext(s_journal_rep_progressbar_end, 0, _progressbarBgX + progressbarBgWidth, _progressbarBgY + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);

draw_sprite_ext(s_journal_rep_progressbar_frame_repeat, 0, progressOffsetX, progressOffsetY + _offsetY, progressbarWidth, surfaceScale, 0, c_white, 1);
draw_sprite_ext(s_journal_rep_progressbar_frame_start, 0, progressOffsetX, progressOffsetY + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
draw_sprite_ext(s_journal_rep_progressbar_frame_end, 0, progressOffsetX + progressbarWidth, progressOffsetY + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
scr_drawText(_progressbarBgX + (progressbarBgWidth / 2), _progressbarBgY + _offsetY + (progressbarBgHeight / 2), string(reputation) + "/" + string(6000), 16777215, 1, 1, global.f_digits, textScale);
_offsetY += progressbarHeight;
_offsetY = max(titleHeight, progressHeight) + (spaceHeight * 2);
scr_colorTextDraw(descriptionTextMap, contentX, contentY + _offsetY);
_offsetY += descriptionHeight;
scr_drawTextExt(contentX + (contentWidth / 2), contentY + _offsetY, repLogTitle, 16777215, contentWidth, 1, 0, global.f_digits, textScale);
_offsetY += repLogTitleHeight;
scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;
var _repLogListSize = ds_list_size(repLogList);

for (var _i = 0; _i < _repLogListSize; _i += 3)
{
    var _repLog = ds_list_find_value(repLogList, _i);
    var _repLogColor = ds_list_find_value(repLogList, _i + 1);
    var _repLogHeight = ds_list_find_value(repLogList, _i + 2);
    scr_drawTextExt(contentX, contentY + _offsetY, _repLog, _repLogColor, contentWidth, 0, 0, global.f_dmg, textScale);
    _offsetY += _repLogHeight;
}
