function scr_campfire_pot_change()
{
    if (is_pot)
    {
        with (o_craftingFoodMenu)
        {
            var indexToSet = 1;
            
            if (other.owner != id)
            {
                with (o_inv_consum)
                {
                    if (is_pot && owner == other.id)
                    {
                        indexToSet = 0;
                        break;
                    }
                }
            }
            else
            {
                indexToSet = 0;
            }
            
            have_pot = indexToSet == 0;
            
            with (parent)
            {
                if (array_length(sprite_array) > 0)
                {
                    sprite_index = sprite_array[indexToSet];
                    scr_set_hl();
                }
            }
        }
    }
}
