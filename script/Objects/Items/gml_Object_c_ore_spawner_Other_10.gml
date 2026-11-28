if (!instance_exists(o_dungeon_controller))
{
    instance_destroy();
    exit;
}

var _tier = o_dungeon_controller.settings.Tier;
var _spawnChance = 30 + (10 * _tier);

if (!scr_chance_value(_spawnChance))
{
    instance_destroy();
    exit;
}

var _getOreType = function(arg0)
{
    var _chanceTableArray = [[5, 10, 30, 55], [10, 20, 30, 40], [20, 30, 30, 20], [30, 40, 20, 10], [40, 50, 5, 5]];
    var _oreChanceArray = _chanceTableArray[arg0 - 1];
    var _size = array_length(_oreChanceArray);
    var _rnd = irandom(100);
    var _cumulative = 0;
    
    for (var i = 0; i < _size; i++)
    {
        _cumulative += _oreChanceArray[i];
        
        if (_rnd <= _cumulative)
            return i;
    }
    
    return -1;
};

var _oreObjTableArray = [[5065, 3042, 9610, 1514, 7128], [1028, 3488, 8126, 422, 7303], [89, 2084, 1637, 1356, 1755], [2546, 1010, 1545, 3748, 7108]];
var _oreId = _getOreType(_tier);

if (_oreId == -1)
{
    instance_destroy();
    exit;
}

var _oreTypeArray = _oreObjTableArray[_oreId];
var _randomObjId = irandom(array_length(_oreTypeArray) - 1);
var _randomOre = _oreTypeArray[_randomObjId];
var _entityID = instance_create_depth(x + 13, y + 13, depth, _randomOre);
array_push(entitiesIDsArray, _entityID);
