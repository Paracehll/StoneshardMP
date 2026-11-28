function scr_tl_hover_refresh(arg0)
{
    var item = arg0;
    var refreshed = 0;
    
    with (o_hoverRender)
    {
        if (!destroy && instance_exists(owner) && (item == -4 || owner == item) && instance_exists(contentRender))
        {
            var contentObj = contentRender.object_index;
            
            if (contentObj == 4797 || contentObj == 9314 || contentObj == 1446 || object_is_ancestor(contentObj, o_hoverConsum) || object_is_ancestor(contentObj, o_hoverWeapon) || object_is_ancestor(contentObj, o_hoverPotion))
            {
                event_user(15);
                refreshed++;
            }
        }
    }
    
    return refreshed;
}
