skills = global.skillsPanelDataList;
set_number = 0;
max_number = 5;
num = 0;
dash_skills = array_create(0);
all_skills = array_create(0);
alarm[0] = 2;
alarm[1] = 5;
slot = __dsDebuggerListCreate();

for (var _i = 1; _i <= 10; _i++)
{
    var _slot = scr_guiCreateContainer(o_bottompanel.id, 6190, o_bottompanel.depth, 159 + (_i * 32), 42);
    
    with (_slot)
    {
        var _indexString = (_i == 10) ? "0" : string(_i);
        button = _indexString;
        number = _i - 1;
    }
    
    ds_list_add(slot, _slot);
}

var sspOffSet = 0;

if (global.shieldbar == 0 || global.bookbar == 0)
    sspOffSet = 15;

if (global.secondSkillBar == 0)
{
    for (var _i = 1; _i <= 10; _i++)
    {
        var _slot = scr_guiCreateContainer(o_bottompanel.id, 6190, o_bottompanel.depth, 159 + (_i * 32), -13 - sspOffSet);
        
        with (_slot)
        {
            var _indexString = (_i == 10) ? ")" : "!";
            _indexString = (_i == 9) ? "(" : _indexString;
            _indexString = (_i == 8) ? "*" : _indexString;
            _indexString = (_i == 7) ? "&" : _indexString;
            _indexString = (_i == 6) ? "^" : _indexString;
            _indexString = (_i == 5) ? "%" : _indexString;
            _indexString = (_i == 4) ? "$" : _indexString;
            _indexString = (_i == 3) ? "#" : _indexString;
            _indexString = (_i == 2) ? "@" : _indexString;
            button = _indexString;
            number = _i + 9;
        }
        
        ds_list_add(slot, _slot);
    }
}

if (global.secondSkillBar == 1)
{
    for (var _i = 1; _i <= 5; _i++)
    {
        var _slot = scr_guiCreateContainer(o_bottompanel.id, 6190, o_bottompanel.depth, 315 + (_i * 32), (global.bookbar == 0) ? -28 : -13);
        
        with (_slot)
        {
            var _indexString = (_i == 5) ? "%" : "!";
            _indexString = (_i == 4) ? "$" : _indexString;
            _indexString = (_i == 3) ? "#" : _indexString;
            _indexString = (_i == 2) ? "@" : _indexString;
            button = _indexString;
            number = _i + 9;
        }
        
        ds_list_add(slot, _slot);
    }
}
