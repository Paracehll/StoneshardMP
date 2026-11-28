function scr_mod_enchant_specify(arg0, arg1)
{
    scr_close_dialog();
    
    with (o_inventory)
    {
        if (!active)
            event_user(0);
    }
    
    with (owner)
    {
        with (instance_create_depth(x, y, 0, o_skill_enchant_specify))
        {
            parent = other.id;
            do_extra_enchantment = other.do_extra_enchantment;
            target_metatype = arg0;
            enchant_key = arg1;
            event_user(10);
        }
    }
}
