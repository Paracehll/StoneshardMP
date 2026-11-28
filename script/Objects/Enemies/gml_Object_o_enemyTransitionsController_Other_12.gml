var _enemiesPointsList = enemiesPointsList;
var _enemiesPointsListSize = ds_list_size(_enemiesPointsList);

if (_enemiesPointsListSize == 0)
{
    scr_enemyTransitTriggersCreate();
    
    with (o_enemyTransitSpawnTrigger)
        ds_list_add(_enemiesPointsList, x, y);
    
    instance_destroy(o_enemyTransitSpawnTrigger);
    _enemiesPointsListSize = ds_list_size(_enemiesPointsList);
}

enemiesPointsArray = [];

for (var _i = 0; _i < _enemiesPointsListSize; _i += 2)
    array_push(enemiesPointsArray, [ds_list_find_value(_enemiesPointsList, _i), ds_list_find_value(_enemiesPointsList, _i + 1)]);
