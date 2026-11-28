function scr_teleportation_calls(arg0 = id, arg1 = id)
{
    with (arg0)
    {
        scr_rest_disable();
        
        with (o_db_crowbar)
            event_user(6);
        
        scr_skill_call_buff(6102, id);
        scr_skill_call_buff(1663, id);
        scr_skill_call_buff(8012, id);
        scr_skill_call_buff(259, id);
        scr_skill_call_buff(361, id);
        scr_skill_call_buff(9439);
        scr_skill_call_passive(2082, id);
        scr_skill_call_passive(913, arg1, id);
        
        if (object_index == o_astral_phantasm)
        {
            scr_skill_category_change_KD_enemy(id, -100);
            x_start = x;
            y_start = y;
        }
        
        with (o_proselyte_anmarrak_tentacle)
        {
            if (owner == other.id)
                instance_destroy();
        }
    }
}
