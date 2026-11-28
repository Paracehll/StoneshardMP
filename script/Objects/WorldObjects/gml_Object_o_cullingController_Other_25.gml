for (var _object = 0; object_exists(_object); _object++)
{
    if (object_is_ancestor(_object, o_cullingParent))
    {
        var _instance = instance_create_depth(-100, -100, 0, _object);
        
        with (_instance)
        {
            __show_debug_message("ID: " + string(_object) + " NAME: " + string(object_get_name(object_index)) + " CULLING EXISTS: " + string(variable_instance_exists(id, "culling")));
            instance_destroy(id, false);
        }
    }
}
