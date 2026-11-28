function scr_cook_check_static_pot(arg0 = 12781)
{
    if (instance_exists(o_craftingFoodMenu))
    {
        if (o_craftingFoodMenu.is_static_pot)
        {
            if (owner == o_craftingFoodMenu.id)
            {
                s_index = arg0;
                can_pick = false;
            }
        }
    }
}
