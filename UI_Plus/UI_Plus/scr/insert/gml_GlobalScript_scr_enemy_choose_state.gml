if instance_exists(o_player)
{
    with (o_unit)
    {
        if (scr_instance_exists_in_list(o_db_bleed_parent) && global.bleedIndicator)
        {
            if instance_exists(o_controller)
            {
                if o_controller.show_agred_state
                {
                    if (id != o_player.id)
                    {
                        if (!instance_exists(o_UIP_debuff_bleed_indicator))
                        {
                            with (instance_create_depth(x, y, -11020, o_UIP_debuff_bleed_indicator))
                                parent = other.id
                        }
                    }
                }
            }
        }
        if (scr_instance_exists_in_list(o_db_immob) && global.immobIndicator)
        {
            if instance_exists(o_controller)
            {
                if o_controller.show_agred_state
                {
                    if (id != o_player.id)
                    {
                        if (!instance_exists(o_UIP_debuff_immobilize_indicator))
                        {
                            with (instance_create_depth(x, y, -11020, o_UIP_debuff_immobilize_indicator))
                                parent = other.id
                        }
                    }
                }
            }
        }
        if (scr_instance_exists_in_list(o_db_immobilized_special) && global.immobIndicator)
        {
            if instance_exists(o_controller)
            {
                if o_controller.show_agred_state
                {
                    if (id != o_player.id)
                    {
                        if (!instance_exists(o_UIP_debuff_immobilize_indicator))
                        {
                            with (instance_create_depth(x, y, -11020, o_UIP_debuff_immobilize_indicator))
                                parent = other.id
                        }
                    }
                }
            }
        }
        if (scr_instance_exists_in_list(o_db_stagger) && global.staggIndicator)
        {
            if instance_exists(o_controller)
            {
                if o_controller.show_agred_state
                {
                    if (id != o_player.id)
                    {
                        if (!instance_exists(o_UIP_debuff_stagger_indicator))
                        {
                            with (instance_create_depth(x, y, -11020, o_UIP_debuff_stagger_indicator))
                                parent = other.id
                        }
                    }
                }
            }
        }
    }
}