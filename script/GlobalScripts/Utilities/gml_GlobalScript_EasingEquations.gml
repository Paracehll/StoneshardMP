function easeInOutCubic(arg0)
{
    return (arg0 < 0.5) ? (4 * arg0 * arg0 * arg0) : (1 - (power((-2 * arg0) + 2, 3) / 2));
}

function easeOutCubic(arg0)
{
    return 1 - power(1 - arg0, 3);
}

function easeInBack(arg0)
{
    return (2.70158 * arg0 * arg0 * arg0) - (1.70158 * arg0 * arg0);
}

function easeOutBack(arg0)
{
    var _c1 = 1.70158;
    var _c3 = _c1 + 1;
    return 1 + (2.70158 * power(arg0 - 1, 3)) + (1.70158 * power(arg0 - 1, 2));
}

function easeLinear(arg0)
{
    return arg0;
}
