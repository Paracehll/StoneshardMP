function scr_check_news()
{
    with (owner)
    {
        if (instance_is(self, 4563) && !scr_npc_get_global_info("is_quest"))
            return ds_list_size(news_list) > 0;
    }
    
    return false;
}
