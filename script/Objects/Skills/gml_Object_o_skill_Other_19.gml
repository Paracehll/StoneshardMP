with (o_player)
    scr_setside(6999);

var _cur = 2131;

if (pointed == "Target Point")
    _cur = scr_skillUIPointTarget();
else if (pointed == "Target Area")
    _cur = scr_skillUITargetArea();
else if (pointed == "Target Object" || pointed == "Target Ally")
    _cur = scr_skillUITargetObject();

with (o_floor_target)
    cursor = _cur;
