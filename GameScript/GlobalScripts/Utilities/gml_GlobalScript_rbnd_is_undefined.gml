function __is_undefined(arg0)
{
    return is_undefined(arg0) || (is_ptr(arg0) && arg0 == pointer_null);
}
