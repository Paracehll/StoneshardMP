event_inherited();

if (roomEntityIsLoaded)
    exit;

scr_locationRoomEntityInitDataSet("dynamic", roomEntityTag, roomEntityPresetTag);

if (scr_chance_value(50))
    scr_enemy_create(x + 26, y, choose(3832, 3837, 3841, 3850));
else
    scr_enemy_create(x - 26, y, choose(3832, 3837, 3841));

scr_locationRoomEntityInitDataResetPrevious();
