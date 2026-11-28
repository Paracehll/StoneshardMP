var _he_zone_prev = -4;

if (variable_global_exists("he_zone"))
    _he_zone_prev = global.he_zone;

global.he_zone = id;
event_perform_object(spell, ev_other, ev_user15);
global.he_zone = _he_zone_prev;
