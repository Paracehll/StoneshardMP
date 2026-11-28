event_inherited();
use_count = max_use;
var _length = array_length(mark_array);

for (var i = 0; i < _length; i++)
    scr_onUnitEffectDestroy(mark_array[i]);

with (o_pierce_through_missile)
    target_array = other.target_array;

target_array = [];
mark_array = [];
