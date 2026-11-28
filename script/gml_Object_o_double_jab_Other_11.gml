var _enemy_is_life = false;

if (instance_exists(target))
{
    if (target.HP >= 1)
        _enemy_is_life = true;
}

if (is_player(owner))
{
    if (hit == 2 || !_enemy_is_life)
        scr_skill_change_KD(6465, -3);
}
else if (hit == 2 || !_enemy_is_life)
{
    with (owner)
    {
        var _kd = scr_get_value_Dmap("Double_Jab", "KD");
        scr_skill_change_KD_enemy("Double_Jab", _kd - 3);
    }
}
