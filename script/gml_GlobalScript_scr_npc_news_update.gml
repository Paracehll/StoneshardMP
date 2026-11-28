function scr_npc_news_update(arg0)
{
    if (!(have_news && chat) && global.debug_forcerumor_mode == 0)
        exit;
    
    ds_list_shuffle(chat_list);
    __dsDebuggerListClear(news_list);
    ds_list_add(news_list, ds_list_find_value(no_chat, irandom(ds_list_size(no_chat) - 1)));
    
    if (arg0)
    {
        scr_npc_set_global_info("news_left", min(ds_list_size(chat_list), choose(1, 2)));
        
        if ((rumors && scr_chance_value(40)) || global.debug_forcerumor_mode > 0)
            scr_npc_set_global_info("rumors_generate", true);
    }
}
