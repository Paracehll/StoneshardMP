if (turns_left && instance_exists(target) && instance_exists(owner))
{
    if (turns_left == 4)
    {
        var _hands_debuff = -(30 - global.open_weapon_one_hand_skills);
        
        with (owner)
        {
            scr_audio_play_at(2092);
            
            if (is_player())
            {
                other.turns_left = 2;
                other.mainhand_debuff = scr_temp_incr_atr("Mainhand_Efficiency", _hands_debuff, 1, id, id, true);
                other.offhand_defuff = scr_temp_incr_atr("Offhand_Efficiency", _hands_debuff, 1, id, id, true);
                scr_player_buff_buffer();
            }
        }
    }
    
    with (owner)
    {
        scr_skill_attack();
        
        with (other.id)
            event_user(0);
        
        scr_skill_hit(choose(1187, 1189));
        
        if (is_player())
        {
            with (o_offhand_atack_skill)
            {
                play_animation = choose(1187, 1189);
                event_call = true;
                attack_mod = true;
            }
        }
        else
        {
            other.alarm[0] = 6;
        }
    }
    
    first_turn = false;
    
    if (instance_exists(target))
    {
        if (target.HP <= 0)
            instance_destroy();
    }
}
else
{
    instance_destroy();
}

turns_left--;

if (turns_left <= 0)
{
    if (is_player(owner) && !scr_two_hands_check())
    {
        instance_destroy();
    }
    else if (is_success_hit && can_change_turns)
    {
        can_change_turns = false;
        
        if (is_player(owner))
            turns_left = 1;
        else
            turns_left = 0;
    }
}
