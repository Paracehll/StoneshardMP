var _body_array = array_create(0);

with (o_db_bleed_parent)
{
    if (instance_exists(target) && target.id == other.owner.id)
    {
        instance_destroy();
        array_push(_body_array, id_name);
    }
}

var _count = array_length(_body_array);
var _pain = 10;

with (owner)
{
    scr_guiAnimation(89);
    scr_audio_play_at(2446);
    
    with (scr_instance_exists_in_list(5948))
        instance_destroy();
    
    if (scr_instance_exists_in_list(6057))
        _pain = 5;
}

scr_atr_incr("Pain", _pain * _count);

for (var i = 0; i < _count; i++)
{
    var _body_part = _body_array[i];
    var _resistance_type = "Bleeding_Resistance_Hands";
    scr_injuryChange(owner.id, _body_part, -3);
    
    if (_body_part == "head")
        _resistance_type = "Bleeding_Resistance_Head";
    else if (_body_part == "tors")
        _resistance_type = "Bleeding_Resistance_Tors";
    else if (_body_part == "legs" || _body_part == "rlegs")
        _resistance_type = "Bleeding_Resistance_Legs";
    
    scr_temp_effect_update(object_index, owner, _resistance_type, 33, 240, 1);
}

instance_destroy();
