function scr_timeEveryDayTrigger()
{
    if (!(0 || global.playerGridX == -4))
    {
        scr_psy_set("ChatTime", 0);
        scr_psy_set("BookTime", 0);
        scr_psy_set("SanityNPCTradeTime", 0);
        scr_psy_set("SanityBlessDwarfAccum", 0);
        scr_psy_set("MoraleCookMax", 0);
        scr_psy_set("SanityCookMax", 0);
        scr_psy_set("SanityCraftMax", 0);
        
        with (o_time_controller)
            event_user(6);
        
        scr_atr_set_simple("Around_Aldor", 0);
        scr_caravanFollowerPerksCooldownDecrease();
        scr_caravanFollowerSpendingTimeAdd();
        var _owner = scr_glmap_getOwnerLocation();
        
        if (scr_globaltile_get("playerInJail", _owner.x, _owner.y))
        {
            scr_psy_change("MoraleSituational", -3, "jail");
            var _time = scr_globaltile_get("playerInJailTime", _owner.x, _owner.y) - 1;
            scr_globaltile_set("playerInJailTime", _time, _owner.x, _owner.y);
            
            with (o_npc_guard)
            {
                scr_npc_set_global_info("current_floor", "H2");
                scr_invis_disable_npc(false);
                scr_stateMoveToPlayer();
            }
        }
        else
        {
            scr_caravanFollowerLoyaltyAdd("", 1.5, true);
        }
    }
}
