event_inherited();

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

if (highlightGridX == coachmanGridX && highlightGridY == coachmanGridY)
    exit;

if (scr_glmap_hascollision(highlightGridX, highlightGridY))
{
    with (highlightID)
        cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.coachmanPath, other.gold, "unavailable");
    
    exit;
}

var _locationIndex = scr_array_get_index(coachmanLocations, scr_globaltile_get("Location", highlightGridX, highlightGridY, "N/A"));
var _locationExists = false;

if (_locationIndex != -1)
{
    var _locationRoomIndex = coachmanLocations[_locationIndex + 1];
    var _locationRoomName = "N/A";
    
    if (_locationRoomIndex != -1)
        _locationRoomName = room_get_name(_locationRoomIndex);
    
    if (_locationRoomName == "N/A" || _locationRoomName == scr_globaltile_get("room_type", highlightGridX, highlightGridY, "N/A"))
        _locationExists = true;
}

if (!_locationExists)
{
    with (highlightID)
        cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.coachmanPath, other.gold, "unavailableCoachman");
    
    exit;
}

var _timer = get_timer();
coachmanPath.generateFromGrid(global.astarCartGrid, (coachmanGridX * 3) + 1, (coachmanGridY * 3) + 1, (highlightGridX * 3) + 1, (highlightGridY * 3) + 1);
__show_debug_message("ctr_CartPathCoachman TIME ELAPSED: " + string(get_timer() - _timer));

if (gold < coachmanPath.getPrice())
{
    with (highlightID)
        cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.coachmanPath, other.gold, "unavailableGold");
    
    event_user(13);
    exit;
}

with (highlightID)
{
    image_index = 0;
    cartPathTextDataArray = scr_hoversCartPathTextDataGenerate(other.coachmanPath, other.gold);
}
