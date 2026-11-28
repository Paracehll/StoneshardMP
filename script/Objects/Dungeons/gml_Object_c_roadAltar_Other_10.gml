var _playerRaceKey = scr_atr("raceKey");
var _playerPrayKey = "pray" + _playerRaceKey;

if (raceKey != _playerRaceKey)
{
    scr_random_speech(_playerPrayKey + raceKey + "Altar", 100);
    exit;
}

if (scr_instance_exists_in_list(blessType, o_player.buffs))
{
    scr_random_speech(_playerPrayKey + "CD", 100);
    exit;
}

scr_allturn();
scr_effect_create(blessType, blessDuration);
scr_actionsLog(_playerPrayKey, [scr_actionsLogGetName(5376)]);
scr_random_speech(_playerPrayKey, 100);
event_user(5);
