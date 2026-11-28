if (!is_execute)
{
    scr_characterStatsUpdateAdd("openedChests", 1);
    scr_characterStatsUpdateAdd("openedContainers", 1);
}

event_inherited();
