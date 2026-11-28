data = __dsDebuggerMapDestroy(data);

if (!object_is_ancestor(object_index, o_abstractGrow))
{
    category = __dsDebuggerListDestroy(category);
    attributes_value_map = __dsDebuggerMapDestroy(attributes_value_map);
    attributes_duration_map = __dsDebuggerMapDestroy(attributes_duration_map);
    attributes_data = __dsDebuggerMapDestroy(attributes_data);
}
