function scr_equip_code()
{
    with (o_Meditative_Attitude)
    {
        if (is_activate)
        {
            event_user(0);
            event_user(2);
        }
    }
    
    other.equipped = equipped_number;
    other.equipped_id = id;
    other.owner = o_inventory.id;
    children = other.id;
    
    with (other.id)
    {
        scr_item_select(false);
        scr_item_placed();
        scr_itemCharSpritesInit();
    }
    
    if (ds_map_find_value(other.data, "is_cursed"))
        audio_play_sound(choose(snd_cursed_item_apply_st_1, snd_cursed_item_apply_st_2, snd_cursed_item_apply_st_3), 4, 0);
    
    with (other.id)
        event_user(1);
    
    scr_guiContainerChildAdd(id, other.id);
    scr_guiContainerRebuild(id);
    scr_guiContainerUpdate(id);
    scr_weapon_is_change();
    
    with (children)
        scr_steal();
}
