event_inherited();

if (roomEntityIsLoaded)
    exit;

scr_locationRoomEntityInitDataSet("dynamic", roomEntityTag, roomEntityPresetTag);

repeat (15)
{
    var _x = x + (26 * choose(-1, 1));
    var _y = y + (26 * choose(-1, 1));
    
    if (scr_enemy_create(_x, _y, 3948) != -4)
        break;
}

scr_locationRoomEntityInitDataResetPrevious();
