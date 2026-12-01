var sspOffSet = 0
if (global.shieldbar == 0 || global.bookbar == 0)
    sspOffSet = 15
if (global.secondSkillBar == 0)
{
    for (_i = 1; _i <= 10; _i++)
    {
        _slot = scr_guiCreateContainer(o_bottompanel.id, o_skill_slot, o_bottompanel.depth, (159 + (_i * 32)), (-13 - sspOffSet))
        with (_slot)
        {
            _indexString = (_i == 10 ? ")" : "!")
            _indexString = (_i == 9 ? "(" : _indexString)
            _indexString = (_i == 8 ? "*" : _indexString)
            _indexString = (_i == 7 ? "&" : _indexString)
            _indexString = (_i == 6 ? "^" : _indexString)
            _indexString = (_i == 5 ? "%" : _indexString)
            _indexString = (_i == 4 ? "$" : _indexString)
            _indexString = (_i == 3 ? "#" : _indexString)
            _indexString = (_i == 2 ? "@" : _indexString)
            button = _indexString
            number = (_i + 9)
        }
        ds_list_add(slot, _slot)
    }
}
if (global.secondSkillBar == 1)
{
    for (_i = 1; _i <= 5; _i++)
    {
        _slot = scr_guiCreateContainer(o_bottompanel.id, o_skill_slot, o_bottompanel.depth, (315 + (_i * 32)), (global.bookbar == 0 ? -28 : -13))
        with (_slot)
        {
            _indexString = (_i == 5 ? "%" : "!")
            _indexString = (_i == 4 ? "$" : _indexString)
            _indexString = (_i == 3 ? "#" : _indexString)
            _indexString = (_i == 2 ? "@" : _indexString)
            button = _indexString
            number = (_i + 9)
        }
        ds_list_add(slot, _slot)
    }
}
