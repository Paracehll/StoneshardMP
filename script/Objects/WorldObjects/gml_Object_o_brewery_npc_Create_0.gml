event_inherited();
dialog_id = "osbrook_brewery_quest_merc";
town = "OsbrookBrewery";
time_period_night = time_period_day;
agroCD = 0;
can_trade_array = [0, 0, 0, 0];
voice_tag_crimeAlarm = "";

if (!scr_quest_get_complete("Brewery"))
    attack_tolerance = 0;

postTakeDamage = function(arg0)
{
    if (instance_is(arg0, 5376) && attack_count >= (attack_tolerance - 1))
    {
        with (o_brewery_npc)
        {
            if (is_neutral)
            {
                scr_npc_transition_to_enemy();
                scr_stateAttackAbs(true);
            }
        }
        
        scr_dialogue_brewery_discard_brewer_route();
    }
};
