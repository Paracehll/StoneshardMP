with (target)
{
    if (object_is_ancestor(object_index, o_vamp))
    {
        var _banner = scr_instance_exists_in_list(o_b_crimson_banner_effect);
        
        if (!_banner)
        {
            scr_effect_create(o_b_crimson_banner_effect, 1, id, id);
        }
        else
        {
            with (_banner)
                duration++;
        }
    }
}
