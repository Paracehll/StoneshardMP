event_inherited();
var _change = duration_change;

if (_change == -0.5)
    _change = -((duration % 2) != 0);

with (o_db_drunk)
    changeDuration(_change);
