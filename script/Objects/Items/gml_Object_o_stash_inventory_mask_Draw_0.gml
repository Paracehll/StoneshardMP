event_inherited();
var _owner = guiParent;
var _x = x + _owner.adaptiveOffsetX;
var _y = y + _owner.adaptiveOffsetY;
var _stashSprite = _owner.stashSprite;
var _gold = 0;
var _fodder = 0;

with (o_inv_gold)
{
    if (owner == _owner)
        _gold += stack;
}

with (c_inv_moneybag)
{
    if (owner == _owner)
        _gold += ds_map_find_value(data, "Stack");
}

_gold += scr_gold_count_stash(global.caravanStashDataList1);
_gold += scr_gold_count_stash(global.caravanStashDataList2);
_gold += scr_gold_count_stash(global.caravanStashDataList3);
_gold += scr_gold_count_stash(global.caravanStashDataList4);

if (instance_exists(o_trade_inventory))
    _gold += o_player.gold;

_fodder += scr_caravanFodderGet();

if (_stashSprite != -1)
    draw_sprite(_stashSprite, 0, _x, _y);

var _offsetX = _x + 62;
var _offsetY = _y + 3;
scr_drawText(_offsetX, _offsetY, _gold, 16777215, 0, 0, global.f_dmg);
_offsetX += (scr_stringGetWidth(string(_gold)) + 8);
draw_sprite(s_fodder_icon, 0, _offsetX, _offsetY);
_offsetX += (fodder_icon_width + 2);
scr_drawText(_offsetX, _offsetY, _fodder, 16777215, 0, 0, global.f_dmg);
