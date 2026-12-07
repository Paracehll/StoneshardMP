function assert(arg0, arg1 = undefined)
{
    if (arg0)
        exit;
    
    if (__is_undefined(arg1))
    {
        show_error("Assertion error", true);
        exit;
    }
    
    arg1 = string_replace_all(arg1, "\\{", "&cvbr;");
    
    for (var i = 2; i < argument_count; i++)
        arg1 = string_replace(arg1, "{" + string(i - 2) + "}", argument[i]);
    
    arg1 = string_replace_all(arg1, "&cvbr;", "{");
    show_error("Assertion error: " + arg1, true);
}
