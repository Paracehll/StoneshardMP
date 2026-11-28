var _spr = sprite_index;
var _state = state;

if (array_length(working_array) > 0)
{
    event_inherited();
    scr_roamer_animation_end();
}

if (_state == "talk" && state_kd)
{
    state = _state;
    var _scale = image_xscale;
    scr_npc_change_animation(_spr);
    image_xscale = _scale;
}
