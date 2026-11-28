function scr_steal()
{
    if (owner.object_index == o_inventory || object_is_ancestor(owner.object_index, o_container_inventory))
        scr_item_set_stollen();
}
