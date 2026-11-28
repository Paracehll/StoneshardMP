var _num = scr_globaltile_get("quest_turn_counter");

if (_num > 0)
    _num = _num + 1;
else
    _num = 1;

scr_globaltile_set("quest_turn_counter", _num);
