scr_weapon_is_change();
var _hp = scr_atr("HP");
var _mp = scr_atr("MP");
HP = _hp;
MP = _mp;
scr_atr_calc(5376);
HP = _hp;
MP = _mp;
exit;

for (var i = 0; i < array_length(deactivated_array); i++)
{
    with (deactivated_array[i])
    {
        var _slot = __asset_get_index(equipped_slot);
        temp_x = (_slot.x - (sprite_width / 2) - owner.x) + _slot.xshift;
        temp_y = (_slot.y - (sprite_height / 2) - owner.y) + _slot.y_shift;
        xx = -10000000;
        x = xx;
        _slot.deactivated_children = id;
    }
}

scr_weapon_is_change();
