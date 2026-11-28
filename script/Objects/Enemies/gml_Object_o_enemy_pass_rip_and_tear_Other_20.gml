event_inherited();
var _save_counter = save_counter;

with (target)
{
    if (xPreviousTurn == grid_x && yPreviousTurn == grid_y)
        _save_counter++;
    else
        _save_counter = 0;
}

_save_counter = min(6, _save_counter);
save_counter = _save_counter;

if (save_counter)
{
    with (owner)
    {
        Immob_Chance += (9 * _save_counter);
        Bodypart_Damage += (6 * _save_counter);
        Armor_Piercing += (6 * _save_counter);
        Hit_Chance += (6 * _save_counter);
        FMB -= (6 * _save_counter);
    }
}
