function scr_weapon_slot_equip(arg0, arg1)
{
    with (o_weapon_slot_parent)
    {
        with (children)
        {
            equipped = false;
            equipped_id = -4;
        }
    }
    
    with (arg0)
    {
        with (children)
        {
            equipped = arg1;
            equipped_id = equipped ? other.id : -4;
        }
    }
}
