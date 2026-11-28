event_inherited();

if (caravanFodder == -1)
{
    if (guiParent.mapInteractiveState == 1)
        caravanFodder = scr_caravanFodderGet(true, true);
    else
        caravanFodder = scr_caravanFodderGet(false, true);
}

if (scr_globalmapIsBorder(highlightGridX, highlightGridY))
{
    event_user(13);
    exit;
}

if (scr_globalmapFogExists(highlightGridX, highlightGridY) && !scr_globalmapPaperExists(highlightGridX, highlightGridY, true))
{
    event_user(13);
    exit;
}

highlightID = scr_globalmapHighlightCreate(highlightGridX, highlightGridY, 1, scr_globalmapHighlightGetHoverObject(highlightGridX, highlightGridY), hoverPlacementsArray);

if (highlightGridX == caravanGridX && highlightGridY == caravanGridY)
    exit;

var _tileType = scr_globaltile_get("Type", highlightGridX, highlightGridY, "N/A");
var _tileSubtype = scr_globaltile_get("Subtype", highlightGridX, highlightGridY, "N/A");

if (_tileType == "Settlement")
{
    with (highlightID)
        cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailableSettlement");
    
    exit;
}

if (_tileType == "Dungeon")
{
    if (_tileSubtype == "Cave")
    {
        if (scr_globaltile_get("isOpen", highlightGridX, highlightGridY, false))
        {
            with (highlightID)
                cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailableDungeon");
            
            exit;
        }
        else if (scr_glmap_getMarkKey(highlightGridX, highlightGridY) != "N/A")
        {
            with (highlightID)
                cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailablePOI");
            
            exit;
        }
    }
    else
    {
        with (highlightID)
            cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailableDungeon");
        
        exit;
    }
}

if (_tileType == "PointOfInterest")
{
    if (!scr_glmap_isHiddenPOI(highlightGridX, highlightGridY) && (scr_globaltile_get("Subtype", highlightGridX, highlightGridY, "N/A") == "Location" || scr_glmap_getMarkKey(highlightGridX, highlightGridY) != "N/A"))
    {
        with (highlightID)
            cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailablePOI");
        
        exit;
    }
}

if (scr_glmap_hasMountains(highlightGridX, highlightGridY))
{
    with (highlightID)
        cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailableMountain");
    
    exit;
}

if (scr_glmap_hasRoad(highlightGridX, highlightGridY))
{
    with (highlightID)
        cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailableRoad");
    
    exit;
}

if (scr_glmap_hasWater(highlightGridX, highlightGridY) && astar_get_weight(global.astarCaravanGrid, (highlightGridX * 3) + 1, (highlightGridY * 3) + 1) == 1000000)
{
    with (highlightID)
        cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailableWater");
    
    exit;
}

if (scr_glmap_hascollision(highlightGridX, highlightGridY))
{
    with (highlightID)
        cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailable");
    
    exit;
}

if (scr_caravanPositionGetDistance(highlightGridX, highlightGridY) <= scr_caravanSettingsGetMovementRange())
{
    var _isInRange = true;
    var _timer = get_timer();
    caravanPath.generateFromGrid(global.astarCaravanGrid, (caravanGridX * 3) + 1, (caravanGridY * 3) + 1, (highlightGridX * 3) + 1, (highlightGridY * 3) + 1);
    caravanPath.deletePoint(0);
    __show_debug_message("ctr_CartPathCaravan TIME ELAPSED: " + string(get_timer() - _timer));
    
    with (caravanPath)
    {
        var _tilesCount = getTilesCount();
        
        for (var _i = 0; _i < _tilesCount; _i++)
        {
            if (scr_caravanPositionGetDistance(getTileX(_i), getTileY(_i)) > scr_caravanSettingsGetMovementRange())
            {
                _isInRange = false;
                break;
            }
        }
    }
    
    if (!_isInRange)
    {
        with (highlightID)
            cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailableRange");
        
        event_user(13);
        exit;
    }
    
    if (caravanPath.getTilesCount() == 0)
    {
        with (highlightID)
            cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailable");
        
        event_user(13);
        exit;
    }
    
    if (caravanFodder < caravanPath.getPrice())
    {
        with (highlightID)
            cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailableFodder");
        
        event_user(13);
        exit;
    }
    
    with (highlightID)
    {
        image_index = 0;
        cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder);
    }
}
else
{
    with (highlightID)
        cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.caravanPath, other.caravanFodder, "unavailableRange");
    
    event_user(13);
    exit;
}
