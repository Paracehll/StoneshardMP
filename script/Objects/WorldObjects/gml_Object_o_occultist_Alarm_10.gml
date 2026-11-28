event_inherited();

if (roomEntityIsLoaded)
    exit;

scr_locationRoomEntityInitDataSet("dynamic", roomEntityTag, roomEntityPresetTag);

if (scr_chance_value(50))
    scr_enemy_create(x + 26, y, choose(3865, 3867, 3868, 3869));
else
    scr_enemy_create(x - 26, y, choose(3865, 3867, 3868, 3869));

scr_locationRoomEntityInitDataResetPrevious();
