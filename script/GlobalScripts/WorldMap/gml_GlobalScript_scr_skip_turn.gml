function scr_skip_turn()
{
    if (is_allow_actions())
    {
        if (!scr_is_cutscene())
        {
            if (!instance_exists(o_gui_getall))
            {
                if (!instance_exists(o_trade_inventory))
                {
                    if (!instance_exists(o_stash_inventory))
                    {
                        if (!lock_movement)
                        {
                            if (scr_unitTurnGetTime() < 0)
                            {
                                scr_skill_call_passive(6573, id);
                                scr_skill_call_buff(6168, id);
                                audio_play_sound(snd_skip_move, 4, 0);
                                
                                with (o_db_crowbar)
                                    event_user(6);
                                
                                scr_camera_drag_reset();
                                var _fire_debuff = scr_instance_exists_in_list(5912, buffs);
                                var _net_debuff = scr_instance_exists_in_list(5926, buffs);
                                var _web_debuff = scr_instance_exists_in_list(9611, buffs);
                                var _db_constricted = scr_instance_exists_in_list(2974, buffs);
                                
                                if (_fire_debuff)
                                    scr_actionsLog("skipTurnFire", [scr_actionsLogGetName(id)]);
                                
                                if (_net_debuff || _web_debuff)
                                    scr_actionsLog("skipTurnNet", [scr_actionsLogGetName(id)]);
                                
                                if (_fire_debuff == -4 && _net_debuff == -4 && _web_debuff == -4)
                                    scr_actionsLog("skipTurn", [scr_actionsLogGetName(id)]);
                                
                                if (!scr_instance_exists_in_list(361, buffs))
                                {
                                    var __WIL = WIL;
                                    var __AGL = AGL;
                                    var __STR = STR;
                                    
                                    with (_fire_debuff)
                                        duration -= math_round((__WIL * 0.05) + (__AGL * 0.05));
                                    
                                    with (_net_debuff)
                                        duration -= math_round((__AGL * 0.1) + (__STR * 0.1));
                                    
                                    with (_web_debuff)
                                        duration -= math_round((__AGL * 0.1) + (__STR * 0.1));
                                    
                                    with (_db_constricted)
                                        duration -= math_round((__AGL * 0.1) + (__STR * 0.1));
                                }
                                
                                scr_hunger_change(0.005);
                                scr_thirsty_change(0.01);
                                scr_skill_call_buff(6163);
                                scr_allturn();
                                path = -1;
                                scr_backfire_damage_change(id, -10);
                            }
                        }
                    }
                }
            }
        }
    }
}
