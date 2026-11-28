function object_is(arg0, arg1)
{
    return arg0 == arg1 || object_is_ancestor(arg0, arg1);
}
