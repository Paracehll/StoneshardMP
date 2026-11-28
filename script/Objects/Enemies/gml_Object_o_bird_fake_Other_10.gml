if (open_caravan)
{
    scr_animation_blocker_delete();
    open_caravan = false;
    
    with (o_player)
    {
        lock_movement = false;
        ds_list_delete(lock_items, 0);
    }
    
    scr_globalmapCreate(2);
}
