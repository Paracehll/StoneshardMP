event_inherited();
other_slot.slot = "hand";

if (instance_exists(children))
{
    if (instance_exists(other_slot))
    {
        if (children.hands == 2)
        {
            other_slot.slot = "NA";
            
            if (children.haveAmmunitionSlot)
                other_slot.slot = children.ammunitionType;
            
            if (other_slot.children != -4)
            {
                if (instance_exists(other_slot.children))
                {
                    if (other_slot.children.slot != other_slot.slot)
                    {
                        with (other_slot)
                        {
                            sound_is_play = true;
                            event_user(5);
                            sound_is_play = false;
                        }
                    }
                }
            }
        }
    }
    
    if (slot != children.slot)
    {
        children.forced_drop = true;
        event_user(5);
    }
}
