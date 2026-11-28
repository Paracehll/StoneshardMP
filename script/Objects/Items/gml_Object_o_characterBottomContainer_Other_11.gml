event_user(11);

if (instance_exists(o_player))
{
    scr_param_list_add(ds_list_find_value(global.char_text, 17));
    scr_psy_data_clamp();
    var _hungerPercent = scr_hoversGetAttributeValue("Hunger", scr_atr("Hunger"));
    var _hungerPercentLimits = scr_hunger_percent_limits();
    var _thirstyPercent = scr_hoversGetAttributeValue("Thirsty", scr_atr("Thirsty"));
    var _thirstyPercentLimits = scr_thirsty_percent_limits();
    var _intoxicationPercent = scr_hoversGetAttributeValue("Intoxication", scr_atr("Intoxication"));
    var _intoxicationPercentLimits = scr_intoxication_percent_limits();
    var _painPercent = scr_hoversGetAttributeValue("Pain", scr_atr("Pain"));
    var _painPercentLimits = scr_pain_percent_limits();
    var _fatigue = scr_hoversGetAttributeValue("Fatigue", scr_atr("Fatigue"));
    var _fatiguePercentLimits = scr_fatigue_percent_limits();
    var _immunityPercent = math_round(o_player.Immunity);
    var _moralePercent = scr_hoversGetAttributeValue("Morale", scr_atr("Morale"));
    var _moraleSit = scr_psy_get("MoraleSituational", true);
    var _moraleDiet = scr_psy_get("MoraleDiet", true);
    var _moraleRest = scr_psy_get("MoraleRest", true);
    var _sanityPercent = scr_hoversGetAttributeValue("Sanity", scr_atr("Sanity"));
    var _sanitySit = scr_psy_get("SanitySituational", true);
    var _sanityRest = scr_psy_get("SanityRest", true);
    var _sanityLifestyle = scr_psy_get("SanityLifestyle", true);
    var _hungerColor = scr_param_list_color(_hungerPercent, _hungerPercentLimits[0], redColor);
    var _thirstyColor = scr_param_list_color(_thirstyPercent, _thirstyPercentLimits[0], redColor);
    var _intoxicationColor = scr_param_list_color(_intoxicationPercent, _intoxicationPercentLimits[0], redColor);
    var _painColor = scr_param_list_color(_painPercent, _painPercentLimits[0], redColor);
    var _fatigueColor = scr_param_list_color(_fatigue, _fatiguePercentLimits[0], redColor);
    var _immunityColor = scr_param_list_color(_immunityPercent, 50, 16777215, redColor);
    var _moraleColor = scr_param_list_color(_moralePercent, 50, greenColor, redColor);
    var _sanityColor = scr_param_list_color(_sanityPercent, 50, greenColor, redColor);
    scr_param_list_add("Hunger", scr_hoversGetAttributeString("Hunger", _hungerPercent, false), _hungerColor, -4, ["/*PERCENT_LIMIT1*/", _hungerPercentLimits[0], "/*PERCENT_LIMIT2*/", _hungerPercentLimits[1], "/*PERCENT_LIMIT3*/", _hungerPercentLimits[2]]);
    scr_param_list_add("Thirsty", scr_hoversGetAttributeString("Thirsty", _thirstyPercent, false), _thirstyColor, -4, ["/*PERCENT_LIMIT1*/", _thirstyPercentLimits[0], "/*PERCENT_LIMIT2*/", _thirstyPercentLimits[1], "/*PERCENT_LIMIT3*/", _thirstyPercentLimits[2]]);
    scr_param_list_add("Intoxication", scr_hoversGetAttributeString("Intoxication", _intoxicationPercent, false), _intoxicationColor, -4, ["/*PERCENT_LIMIT1*/", _intoxicationPercentLimits[0], "/*PERCENT_LIMIT2*/", _intoxicationPercentLimits[1], "/*PERCENT_LIMIT3*/", _intoxicationPercentLimits[2]]);
    scr_param_list_add("Pain", scr_hoversGetAttributeString("Pain", _painPercent, false), _painColor, -4, ["/*PERCENT_LIMIT1*/", _painPercentLimits[0], "/*PERCENT_LIMIT2*/", _painPercentLimits[1], "/*PERCENT_LIMIT3*/", _painPercentLimits[2]]);
    scr_param_list_add("Fatigue", scr_hoversGetAttributeString("Fatigue", _fatigue, false), _fatigueColor, -4, ["/*PERCENT_LIMIT1*/", _fatiguePercentLimits[0], "/*PERCENT_LIMIT2*/", _fatiguePercentLimits[1], "/*PERCENT_LIMIT3*/", _fatiguePercentLimits[2]]);
    scr_param_list_add("Immunity", scr_hoversGetAttributeString("Immunity", _immunityPercent, false), _immunityColor);
    scr_param_list_add(ds_list_find_value(global.char_text, 18));
    scr_param_list_add("Morale", scr_hoversGetAttributeString("Morale", _moralePercent, false), _moraleColor, -4, ["/*MoraleSituational*/", _moraleSit, "/*MoraleDiet*/", _moraleDiet, "/*MoraleRest*/", _moraleRest]);
    scr_param_list_add("Sanity", scr_hoversGetAttributeString("Sanity", _sanityPercent, false), _sanityColor, -4, ["/*SanitySituational*/", _sanitySit, "/*SanityRest*/", _sanityRest, "/*SanityLifestyle*/", _sanityLifestyle]);
    scr_param_list_add(ds_list_find_value(global.char_text, 19));
    scr_param_list_add("maladiesPlaceholder", "TEXT");
}
