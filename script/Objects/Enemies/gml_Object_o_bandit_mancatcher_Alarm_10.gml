event_inherited();

if (roomEntityIsLoaded)
    exit;

scr_locationRoomEntityInitDataSet("dynamic", roomEntityTag, roomEntityPresetTag);
var _dogCount = irandom_range(1, 2);

repeat (15)
{
    var _x = x + (26 * choose(-1, 1));
    var _y = y + (26 * choose(-1, 1));
    
    if (scr_enemy_create(_x, _y, 3945) != -4)
        _dogCount--;
    
    if (_dogCount == 0)
        break;
}

scr_locationRoomEntityInitDataResetPrevious();
