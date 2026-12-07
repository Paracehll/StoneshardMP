event_inherited();

if (roomEntityIsLoaded)
    exit;

scr_locationRoomEntityInitDataSet("dynamic", roomEntityTag, roomEntityPresetTag);
scr_enemy_create(x - 26, y, choose(3998, 1580, 2556));
scr_enemy_create(x + 26, y, choose(3999, 938, 1646));
scr_locationRoomEntityInitDataResetPrevious();
