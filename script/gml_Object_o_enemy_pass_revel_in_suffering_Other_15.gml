event_inherited();
var _object_index = object_index;

with (target)
{
    scr_temp_effect_update(_object_index, id, "Healing_Received", -6, 3, 4);
    scr_temp_effect_update(_object_index, id, "Pain_Resistance", -6, 3, 4);
}
