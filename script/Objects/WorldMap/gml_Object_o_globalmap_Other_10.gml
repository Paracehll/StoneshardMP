var _visibleAreaWidth = 0;
var _visibleAreaHeight = 0;
var _visibleAreaWidthPrevious = guiVisibleAreaWidth;
var _visibleAreaHeightPrevious = guiVisibleAreaHeight;
var _offsetLeft = 0;
var _offsetTop = 0;
var _depth = 0;

if (fullscreen)
{
    scr_escapeButtonListAdd();
    _visibleAreaWidth = global.cameraWidth;
    _visibleAreaHeight = global.cameraHeight;
    _depth = -12600;
    
    if (journal != -4)
    {
        with (o_gui_button_quests)
            actionKeyNoCheck = false;
    }
    
    audio_group_set_gain(4, 0, 600);
    audio_group_set_gain(3, 0, 700);
    audio_group_set_gain(1, 0, 700);
    
    if (audio_is_playing(snd_mus_worldmap_theme))
        audio_stop_sound(snd_mus_worldmap_theme);
    
    music_snd = audio_play_sound(snd_mus_worldmap_theme, 1, 1);
    audio_sound_set_track_position(music_snd, global.music_position_map);
    audio_sound_gain(music_snd, 0, 0);
    audio_sound_gain(music_snd, 1, 700);
}
else if (journal != -4)
{
    with (journal)
    {
        _visibleAreaWidth = rightContainerWidth;
        _visibleAreaHeight = rightContainerHeight;
        _offsetLeft = guiLayoutOffsetLeft + rightContainerX;
        _offsetTop = guiLayoutOffsetTop + rightContainerY;
        _depth = depth - 1;
    }
    
    with (o_gui_button_quests)
        actionKeyNoCheck = true;
}

depth = _depth;
scr_guiLayoutOffsetUpdate(id, _offsetLeft, _offsetTop);
scr_guiContainerVisibleAreaUpdate(id, _visibleAreaWidth, _visibleAreaHeight);
instance_destroy(o_globalmapMarksUserContext);
scr_globalmapDayNightColorUpdate();

if (_visibleAreaWidthPrevious == 0 && _visibleAreaHeightPrevious == 0)
{
    var _worldCell = 52 * mapScale;
    var _worldCellHalf = _worldCell / 2;
    var _startGridX = -1;
    var _startGridY = -1;
    
    if (global.glmapGridX != -1 && global.glmapGridY != -1)
    {
        _startGridX = global.glmapGridX;
        _startGridY = global.glmapGridY;
        global.glmapGridX = -1;
        global.glmapGridY = -1;
    }
    else
    {
        _startGridX = global.playerGridX;
        _startGridY = global.playerGridY;
    }
    
    mapOffsetNextX = ((_startGridX * _worldCell) + _worldCellHalf) - (_visibleAreaWidth / 2);
    mapOffsetNextY = ((_startGridY * _worldCell) + _worldCellHalf) - (_visibleAreaHeight / 2);
}
else
{
    mapOffsetNextX += ((_visibleAreaWidthPrevious - _visibleAreaWidth) / 2);
    mapOffsetNextY += ((_visibleAreaHeightPrevious - _visibleAreaHeight) / 2);
}

mapScaleSpeed = 1;
mapOffsetSpeed = 1;
mapTargetGridX = -4;
mapTargetGridY = -4;
var _backgroundExtraSize = 50 * fullscreen;
var _backgroundWidth = _visibleAreaWidth + (_backgroundExtraSize * 2);
var _backgroundHeight = _visibleAreaHeight + (_backgroundExtraSize * 2);

with (background)
{
    depth = _depth;
    image_xscale = _backgroundWidth;
    image_yscale = _backgroundHeight;
    scr_guiLayoutOffsetUpdate(id, -_backgroundExtraSize, -_backgroundExtraSize);
    scr_guiSizeUpdate(id, _backgroundWidth, _backgroundHeight);
}

with (blockGUI)
{
    depth = _depth;
    image_xscale = _backgroundWidth;
    image_yscale = _backgroundHeight;
    scr_guiLayoutOffsetUpdate(id, -_backgroundExtraSize, -_backgroundExtraSize);
    scr_guiSizeUpdate(id, _backgroundWidth, _backgroundHeight);
}

with (seaRender)
{
    depth = _depth - 1;
    drawAreaWidth = _visibleAreaWidth;
    drawAreaHeight = _visibleAreaHeight;
    event_user(0);
}

with (mapPartsContainer)
{
    depth = _depth - 2;
    
    for (var _i = 0; _i < guiChildrenCount; _i++)
    {
        with (ds_list_find_value(guiChildrenList, _i))
        {
            depth = _depth - 2;
            drawAreaWidth = _visibleAreaWidth;
            drawAreaHeight = _visibleAreaHeight;
            
            if (contentWidth == 0 && contentHeight == 0)
                event_user(0);
        }
    }
    
    scr_guiContainerLayoutUpdate(id);
}

with (cloudsRender)
{
    depth = _depth - 3;
    drawAreaWidth = _visibleAreaWidth;
    drawAreaHeight = _visibleAreaHeight;
    event_user(0);
}

with (fogPartsContainer)
{
    depth = _depth - 4;
    
    for (var _i = 0; _i < guiChildrenCount; _i++)
    {
        with (ds_list_find_value(guiChildrenList, _i))
        {
            depth = _depth - 4;
            drawAreaWidth = _visibleAreaWidth;
            drawAreaHeight = _visibleAreaHeight;
            
            if (contentWidth == 0 && contentHeight == 0)
                event_user(0);
        }
    }
    
    scr_guiContainerLayoutUpdate(id);
}

with (highlightsContainer)
{
    depth = _depth - 5;
    
    for (var _i = 0; _i < guiChildrenCount; _i++)
    {
        with (ds_list_find_value(guiChildrenList, _i))
            depth = _depth - 5;
    }
}

with (marksContainer)
{
    depth = _depth - 6;
    
    for (var _i = 0; _i < guiChildrenCount; _i++)
    {
        with (ds_list_find_value(guiChildrenList, _i))
        {
            switch (object_index)
            {
                case o_globalmapMarkLocation:
                    depth = _depth - ((sprite_index == s_glmap_mark_SleepingPlace) ? 7 : 6);
                    break;
                
                case o_globalmapMarkHover:
                case o_globalmapMarkHoverCaravan:
                case o_globalmapMarkHoverCoachman:
                    depth = _depth - ((sprite_index == s_glmap_mark_Player || sprite_index == s_glmap_mark_Caravan) ? 8 : 9);
                    break;
                
                case o_globalmapMarkUser:
                    depth = _depth - 10;
                    break;
            }
        }
    }
}

with (interactive)
{
    depth = _depth - 12;
    image_xscale = _visibleAreaWidth;
    image_yscale = _visibleAreaHeight;
    scr_guiSizeUpdate(id, _visibleAreaWidth, _visibleAreaHeight);
}

with (interactiveOverlay)
{
    depth = _depth - 11;
    drawAreaWidth = _visibleAreaWidth;
    drawAreaHeight = _visibleAreaHeight;
    event_user(0);
}

if (fullscreen)
{
    legendRender = scr_guiCreateContainer(id, 3299, _depth - 13);
    
    with (legendRender)
    {
        drawAreaWidth = _visibleAreaWidth;
        drawAreaHeight = _visibleAreaHeight;
        event_user(0);
        guiVisibility = global.glmapLegendVisible;
        scr_guiVisibleUpdate(id, guiVisibility);
        visibleOffsetX = _visibleAreaWidth - guiWidth - other.spaceSize;
        visibleOffsetY = other.spaceSize;
        hiddenOffsetX = _visibleAreaWidth + other.spaceSize;
        hiddenOffsetY = other.spaceSize;
        
        if (guiVisibility)
            scr_guiLayoutOffsetUpdate(id, visibleOffsetX, visibleOffsetY);
        else
            scr_guiLayoutOffsetUpdate(id, hiddenOffsetX, hiddenOffsetY);
    }
    
    scr_guiCreateInteractive(legendRender, 7325, _depth - 13);
}
else if (legendRender != -4)
{
    instance_destroy(legendRender);
    legendRender = -4;
}

if (fullscreen)
{
    controlsRender = scr_guiCreateContainer(id, 1843, _depth - 13);
    
    with (controlsRender)
    {
        drawAreaWidth = _visibleAreaWidth;
        drawAreaHeight = _visibleAreaHeight;
        event_user(0);
        guiVisibility = global.glmapPanelsVisible;
        scr_guiVisibleUpdate(id, guiVisibility);
        visibleOffsetX = other.spaceSize + sprite_get_width(s_globalmap_togglePanels) + other.spaceSize;
        visibleOffsetY = _visibleAreaHeight - guiHeight - other.spaceSize;
        hiddenOffsetX = -(guiWidth + 10);
        hiddenOffsetY = _visibleAreaHeight - guiHeight - other.spaceSize;
        
        if (guiVisibility)
            scr_guiLayoutOffsetUpdate(id, visibleOffsetX, visibleOffsetY);
        else
            scr_guiLayoutOffsetUpdate(id, hiddenOffsetX, hiddenOffsetY);
    }
}
else if (controlsRender != -4)
{
    instance_destroy(controlsRender);
    controlsRender = -4;
}

if (fullscreen)
{
    if (fullscreenButton != -4)
    {
        instance_destroy(fullscreenButton);
        fullscreenButton = -4;
    }
    
    var _controlsRenderHeight = (controlsRender != -4) ? controlsRender.guiHeight : 0;
    togglePanelsButton = scr_guiCreateInteractive(id, 4237, _depth - 13);
    
    with (togglePanelsButton)
        scr_guiLayoutOffsetUpdate(id, other.spaceSize, (_visibleAreaHeight - sprite_height - other.spaceSize) + ((sprite_height - _controlsRenderHeight) / 2));
}
else
{
    fullscreenButton = scr_guiCreateInteractive(id, 2817, _depth - 13);
    
    with (fullscreenButton)
        scr_guiLayoutOffsetUpdate(id, _visibleAreaWidth - sprite_width - other.spaceSize, _visibleAreaHeight - sprite_height - other.spaceSize);
}

event_perform(ev_step, ev_step_begin);
