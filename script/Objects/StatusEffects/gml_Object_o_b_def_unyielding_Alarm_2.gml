event_inherited();

if (!is_load)
{
    with (target)
    {
        scr_guiAnimation_ext(x, y, 2596);
        
        if (is_player())
        {
            with (o_inv_head.children)
            {
                if (i_index_shift)
                    scr_item_helm_toggle_visor(id, false);
            }
        }
    }
}
