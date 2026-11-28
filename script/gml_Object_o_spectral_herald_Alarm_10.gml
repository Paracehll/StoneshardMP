event_inherited();

if (roomEntityIsLoaded)
    exit;

scr_locationRoomEntityInitDataSet("dynamic", roomEntityTag, roomEntityPresetTag);
scr_enemy_create(x - 26, y, choose(938, 4000, 2556));
scr_enemy_create(x + 26, y, choose(3999, 2318, 1683));
scr_locationRoomEntityInitDataResetPrevious();
