event_inherited();
var _count = 1;

with (owner)
{
    var _enemy = scr_enemy_count_around(1, false, false, true);
    var _size = array_length(_enemy);
    
    for (var i = 0; i < _size; i++)
    {
        with (_enemy[i])
        {
            if (scr_chance_value(20))
                scr_effect_create(5951, 1, id, id);
            
            scr_temp_effect_update(other.object_index, id, "FMB", 5, 1, 1);
            scr_temp_effect_update(other.object_index, id, "Toxicity_Change", 0.5, 1, 1);
            scr_temp_effect_update(other.object_index, id, "Morale_Change", -0.25, 1, 1);
        }
    }
}
