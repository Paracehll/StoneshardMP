if (!instance_exists(owner) || !owner.select)
{
    instance_destroy();
    exit;
}

with (owner)
{
    if (select_cell_id != -4 && instance_exists(select_cell_id))
        other.depth = select_cell_id.depth - 2;
}
