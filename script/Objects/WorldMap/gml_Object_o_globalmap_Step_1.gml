if (mapTargetX != -1 && mapTargetY != -1)
{
    var _mapTargetX = (mapTargetX * mapScale) - (guiVisibleAreaWidth / 2);
    var _mapTargetY = (mapTargetY * mapScale) - (guiVisibleAreaHeight / 2);
    mapOffsetNextX = lerp(mapOffsetNextX, _mapTargetX, 0.1);
    mapOffsetNextY = lerp(mapOffsetNextY, _mapTargetY, 0.1);
    mapScaleNext = lerp(mapScaleNext, 1, 0.1);
    mapScaleSpeed = 1;
    mapOffsetSpeed = 1;
    mapScaleMouseX = guiVisibleAreaWidth / 2;
    mapScaleMouseY = guiVisibleAreaHeight / 2;
    
    if (mapOffsetNextX == _mapTargetX && mapOffsetNextY == _mapTargetY)
    {
        mapTargetX = -1;
        mapTargetY = -1;
        __show_debug_message("[GLOBALMAP] Target finished!");
    }
}

if (mapTargetGridX != -4 && mapTargetGridY != -4)
{
    var _worldCell = 52 * mapScale;
    var _mapTargetX = ((mapTargetGridX * _worldCell) + (_worldCell / 2)) - (guiVisibleAreaWidth / 2);
    var _mapTargetY = ((mapTargetGridY * _worldCell) + (_worldCell / 2)) - (guiVisibleAreaHeight / 2);
    mapOffsetNextX = lerp(mapOffsetNextX, _mapTargetX, 0.1);
    mapOffsetNextY = lerp(mapOffsetNextY, _mapTargetY, 0.1);
    mapScaleNext = lerp(mapScaleNext, 1, 0.1);
    mapScaleSpeed = 1;
    mapOffsetSpeed = 1;
    mapScaleMouseX = guiVisibleAreaWidth / 2;
    mapScaleMouseY = guiVisibleAreaHeight / 2;
    
    if (mapOffsetNextX == _mapTargetX && mapOffsetNextY == _mapTargetY)
    {
        mapTargetGridX = -4;
        mapTargetGridY = -4;
        __show_debug_message("[GLOBALMAP] Target finished!");
    }
}

if (edge)
{
    mapOffsetNextX += (global.mouse_edge_x * 10 * mapScale);
    mapOffsetNextY += (global.mouse_edge_y * 10 * mapScale);
}

mapScaleNext = clamp(mapScaleNext, mapScaleMin, mapScaleMax);
mapScale = lerp(mapScale, mapScaleNext, mapScaleSpeed);

if (mapScale != mapScalePrevious)
{
    var _scaleRatio = mapScale / mapScalePrevious;
    mapOffsetNextX = ((mapOffsetNextX + mapScaleMouseX) * _scaleRatio) - mapScaleMouseX;
    mapOffsetNextY = ((mapOffsetNextY + mapScaleMouseY) * _scaleRatio) - mapScaleMouseY;
    mapOffsetX = ((mapOffsetX + mapScaleMouseX) * _scaleRatio) - mapScaleMouseX;
    mapOffsetY = ((mapOffsetY + mapScaleMouseY) * _scaleRatio) - mapScaleMouseY;
    
    with (mapPartsContainer)
    {
        for (var _i = 0; _i < guiChildrenCount; _i++)
        {
            with (ds_list_find_value(guiChildrenList, _i))
            {
                drawScale *= _scaleRatio;
                event_user(1);
            }
        }
        
        scr_guiContainerChildrenSpaceUpdate(id, guiChildrenSpaceLeft * _scaleRatio, guiChildrenSpaceTop * _scaleRatio);
        scr_guiContainerSizeMaxUpdate(id, 999999, guiHeightMax * _scaleRatio);
    }
    
    with (fogPartsContainer)
    {
        for (var _i = 0; _i < guiChildrenCount; _i++)
        {
            with (ds_list_find_value(guiChildrenList, _i))
            {
                drawScale *= _scaleRatio;
                event_user(1);
            }
        }
        
        scr_guiContainerChildrenSpaceUpdate(id, guiChildrenSpaceLeft * _scaleRatio, guiChildrenSpaceTop * _scaleRatio);
        scr_guiContainerSizeMaxUpdate(id, 999999, guiHeightMax * _scaleRatio);
    }
    
    with (highlightsContainer)
    {
        for (var _i = 0; _i < guiChildrenCount; _i++)
        {
            with (ds_list_find_value(guiChildrenList, _i))
            {
                scr_guiLayoutOffsetUpdate(id, guiLayoutOffsetLeft * _scaleRatio, guiLayoutOffsetTop * _scaleRatio);
                image_xscale *= _scaleRatio;
                image_yscale *= _scaleRatio;
            }
        }
    }
    
    with (marksContainer)
    {
        for (var _i = 0; _i < guiChildrenCount; _i++)
        {
            with (ds_list_find_value(guiChildrenList, _i))
                scr_guiLayoutOffsetUpdate(id, guiLayoutOffsetLeft * _scaleRatio, guiLayoutOffsetTop * _scaleRatio);
        }
    }
    
    mapScalePrevious = mapScale;
    global.glmapScale = mapScale;
}

var _borderLeft = 0;
var _borderTop = 0;
var _borderRight = (mapWidth * mapScale) - guiVisibleAreaWidth;
var _borderBottom = (mapHeight * mapScale) - guiVisibleAreaHeight;
mapOffsetNextX = clamp(mapOffsetNextX, _borderLeft, _borderRight);
mapOffsetNextY = clamp(mapOffsetNextY, _borderTop, _borderBottom);
mapOffsetX = clamp(mapOffsetX, _borderLeft, _borderRight);
mapOffsetY = clamp(mapOffsetY, _borderTop, _borderBottom);
mapOffsetX = lerp(mapOffsetX, mapOffsetNextX, mapOffsetSpeed);
mapOffsetY = lerp(mapOffsetY, mapOffsetNextY, mapOffsetSpeed);

if (mapOffsetX != mapOffsetPreviousX || mapOffsetY != mapOffsetPreviousY)
{
    scr_guiContainerChildrenOffsetUpdate(mapPartsContainer, -mapOffsetX, -mapOffsetY);
    scr_guiContainerChildrenOffsetUpdate(fogPartsContainer, -mapOffsetX, -mapOffsetY);
    scr_guiContainerChildrenOffsetUpdate(highlightsContainer, -mapOffsetX, -mapOffsetY);
    scr_guiContainerChildrenOffsetUpdate(marksContainer, -mapOffsetX, -mapOffsetY);
    mapOffsetPreviousX = mapOffsetX;
    mapOffsetPreviousY = mapOffsetY;
}

seaCloudsSpeedMultiplier = lerp(seaCloudsSpeedMultiplier, seaCloudsSpeedMultiplierNext, 0.1);
