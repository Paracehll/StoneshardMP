var _barrier = instance_place(x, y, o_barrier);

if (_barrier)
{
    with (_barrier)
    {
        if (!object_is_ancestor(object_index, o_door_parent))
        {
            if (!isQuestStuff)
            {
                scr_mp_clear_tiles(id);
                instance_destroy(id, false);
            }
        }
    }
}
