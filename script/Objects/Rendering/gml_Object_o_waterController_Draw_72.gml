var _unitsArray = [];
var _unitsArrayLength = 0;

with (o_unit)
{
    if (visible && isGround != 1)
        array_push(_unitsArray, id);
}

_unitsArray = scr_instancesArraySortDepth(_unitsArray);
_unitsArrayLength = array_length(_unitsArray);
var _corpsesArray = [];
var _corpsesArrayLength = 0;

with (o_abstract_corpse)
{
    if (isGround != 1)
        array_push(_corpsesArray, id);
}

_corpsesArray = scr_instancesArraySortDepth(_corpsesArray);
_corpsesArrayLength = array_length(_corpsesArray);
var _lootArray = [];
var _lootArrayLength = 0;

with (o_loot)
{
    if (culling != 0 && isGround == 0)
        array_push(_lootArray, id);
}

_lootArray = scr_instancesArraySortDepth(_lootArray);
_lootArrayLength = array_length(_lootArray);
var _wavesImageIndex = floor(wavesImageIndex);
var _wavesImageIndexPercent = _wavesImageIndex / wavesImageNumber;

with (c_shoreportwaves)
    image_index = image_number * _wavesImageIndexPercent;

with (c_portwaves)
    image_index = image_number * _wavesImageIndexPercent;

wavesImageIndex += wavesImageSpeed;

if (wavesImageIndex >= wavesImageNumber)
    wavesImageIndex = 0;

var _riverImageIndex = floor(riverImageIndex);
var _riverImageIndexPercent = _riverImageIndex / riverImageNumber;

with (c_rivershore)
    image_index = image_number * _riverImageIndexPercent;

riverImageIndex += riverImageSpeed;

if (riverImageIndex >= riverImageNumber)
    riverImageIndex = 0;

for (var _i = 0; _i < rendersArrayLength; _i++)
{
    with (rendersArray[_i])
    {
        unitsArray = _unitsArray;
        unitsArrayLength = _unitsArrayLength;
        corpsesArray = _corpsesArray;
        corpsesArrayLength = _corpsesArrayLength;
        lootArray = _lootArray;
        lootArrayLength = _lootArrayLength;
        time = other.time;
    }
}

time += timeStep;
