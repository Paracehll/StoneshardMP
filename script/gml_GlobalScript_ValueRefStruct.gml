function ValueRefStruct(arg0) constructor
{
    static __assert_type_compat = function(arg0)
    {
        assert(is_numeric(value) == is_numeric(arg0), "Type erorr: variable types aren't compatible ({0} and {1})", typeof(value), typeof(arg0));
    };
    
    static increment = function(arg0)
    {
        self.__assert_type_compat(arg0);
        value += arg0;
    };
    
    static decrement = function(arg0)
    {
        self.__assert_type_compat(arg0);
        value -= arg0;
    };
    
    static multiply = function(arg0)
    {
        self.__assert_type_compat(arg0);
        value *= arg0;
    };
    
    static divide = function(arg0)
    {
        self.__assert_type_compat(arg0);
        value /= arg0;
    };
    
    static set = function(arg0)
    {
        value = arg0;
    };
    
    static unwrap = function()
    {
        return value;
    };
    
    value = arg0;
}

function scr_ref(arg0)
{
    return new ValueRefStruct(arg0);
}
