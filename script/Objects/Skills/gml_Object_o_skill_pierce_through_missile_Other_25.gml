var _is_activate = is_activate;
event_inherited();
use_count = max_use;
var _length = array_length(mark_array);

for (var i = 0; i < _length; i++)
    scr_onUnitEffectDestroy(mark_array[i]);

mark_array = [];
target_array = [];

if (_is_activate)
{
    with (o_attacked_target)
        instance_destroy();
}
