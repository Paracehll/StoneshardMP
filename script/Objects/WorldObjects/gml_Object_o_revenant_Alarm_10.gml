event_inherited();

if (roomEntityIsLoaded)
    exit;

scr_locationRoomEntityInitDataSet("dynamic", roomEntityTag, roomEntityPresetTag);

if (scr_chance_value(75))
    scr_enemy_create(x + 26, y, choose(3849, 3859, 2556));
else
    scr_enemy_create(x - 26, y, choose(3849, 3859, 2556));

scr_locationRoomEntityInitDataResetPrevious();
