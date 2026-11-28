event_inherited();

if (!instance_exists(owner))
    exit;

var _percent_hp = (owner.HP / owner.max_hp) * 100;
var _threshold_array = [85, 60, 45, 30, 15];
var _threshold_array_size = array_length(_threshold_array);

for (var i = 0; i < _threshold_array_size; i++)
{
    if (_percent_hp <= _threshold_array[i] && save_counter <= i)
    {
        with (owner)
        {
            var _kd = scr_get_value_Dmap("Mighty_Swing", "KD");
            scr_set_kd("Mighty_Swing", "KD", 2 + _kd, true);
            scr_effect_create(5917, 1, id, id);
        }
        
        save_counter++;
        break;
    }
}
