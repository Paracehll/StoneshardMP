function math_round(arg0)
{
    arg0 = string_to_real(arg0);
    return sign(arg0) * floor(abs(arg0) + 0.5);
}

function math_ceil(arg0)
{
    arg0 = string_to_real(arg0);
    return sign(arg0) * ceil(abs(arg0));
}

function math_floor(arg0)
{
    arg0 = string_to_real(arg0);
    return sign(arg0) * floor(abs(arg0));
}

function math_precision(arg0, arg1 = 1)
{
    var _multiplier = power(10, arg1);
    return math_round(string_to_real(arg0) * _multiplier) / _multiplier;
}

function math_fraction(arg0, arg1 = 2)
{
    return math_round(string_to_real(arg0) * arg1) / arg1;
}
