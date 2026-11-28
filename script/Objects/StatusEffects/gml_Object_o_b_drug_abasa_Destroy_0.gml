event_inherited();

if (duration <= 0)
{
    scr_effect_create(5938, 280 * (((1.25 + (0.01 * scr_atr("Hunger"))) - (0.025 * o_player.Vitality)) * (1 - (o_player.Toxicity_Resistance / 100))), target, target);
    
    if (is_player(target))
    {
        scr_psy_change("MoraleSituational", -irandom_range(5, 10));
        scr_psy_change("SanitySituational", -irandom_range(5, 10));
    }
}
