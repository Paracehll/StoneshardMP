function instance_is(arg0, arg1)
{
    with (arg0)
        return object_index == arg1 || object_is_ancestor(object_index, arg1);
    
    return false;
}
