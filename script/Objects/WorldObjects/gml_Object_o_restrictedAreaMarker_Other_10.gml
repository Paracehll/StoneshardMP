active = false;
var _currentHour = ds_map_find_value(global.timeDataMap, "hours");
var _lendth = array_length(activePeriodArray);

for (var i = 0; i < _lendth; i++)
{
    var _hour = activePeriodArray[i];
    
    if (_hour[0] > _currentHour && _hour[1] < _currentHour)
    {
        active = true;
        break;
    }
}
