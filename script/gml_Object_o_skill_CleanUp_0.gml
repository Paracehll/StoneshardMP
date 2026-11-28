event_inherited();
data = __dsDebuggerMapDestroy(data);
map_skills = __dsDebuggerMapDestroy(map_skills);
attribute = __dsDebuggerListDestroy(attribute);
mid_text = __dsDebuggerListDestroy(mid_text);

if (!object_is_ancestor(object_index, o_skill_passive))
    text_map = -4;
