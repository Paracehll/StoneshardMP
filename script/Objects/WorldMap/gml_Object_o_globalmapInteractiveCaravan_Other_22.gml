var _price = caravanPath.getPrice();

if (guiParent.mapInteractiveState == 1)
{
    scr_caravanFodderRemove(_price, true, true);
    scr_characterStatsUpdateAdd("usedFodder", _price);
    scr_globalmapCutsceneCartCreate(0, caravanPath);
}
else
{
    scr_caravanFodderRemove(_price, false, true);
    scr_characterStatsUpdateAdd("usedFodder", _price);
    ds_map_set(global.caravanDataMap, "pigeonTimestamp", scr_timeGetTimestampRewind(scr_timeGetTimestamp(), -3, 3));
    scr_delete_item(2041, true, -4, 1);
    scr_characterStatsUpdateAdd("sentPigeons", 1);
    scr_globalmapCutsceneCartCreate(1, caravanPath);
}

caravanPath = -1;
