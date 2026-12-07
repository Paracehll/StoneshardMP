function scr_fogrender_clear()
{
    ds_queue_destroy(queue);
    queue = -1;
}
