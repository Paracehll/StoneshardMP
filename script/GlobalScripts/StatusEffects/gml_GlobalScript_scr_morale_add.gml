function scr_morale_add(arg0, arg1 = id)
{
    with (arg1)
    {
        if (morale_k != 0)
        {
            morale_value += math_round((arg0 * morale_factor) / 100);
            morale_value = min(morale_value, morale_max);
        }
    }
}
