function rotate_x(arg0, arg1, arg2, arg3, arg4, arg5)
{
    arg1 *= arg3;
    arg2 *= arg4;
    return arg0 + ((arg1 * dcos(arg5)) + (arg2 * dsin(arg5)));
}
