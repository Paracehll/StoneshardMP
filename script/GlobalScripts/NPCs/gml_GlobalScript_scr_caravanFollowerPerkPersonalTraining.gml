function scr_caravanFollowerPerkPersonalTrainingCalcPrice()
{
    var _lvl = scr_atr("LVL");
    var _base_price = 100 + (10 * _lvl);
    
    if (scr_caravanFollowerEventLeifGiftTrainingIsActive())
        _base_price = math_round(_base_price * 0.25);
    
    return scr_caravanFollowerPerksGetPrice(_base_price, "o_npc_leif_caravan");
}

function scr_caravanFollowerPerkPersonalTraining(arg0 = "o_b_agility_training")
{
    var _lvl = scr_atr("LVL");
    var _price = scr_caravanFollowerPerkPersonalTrainingCalcPrice();
    var _multiplier = scr_caravanFollowerEventLeifGiftTrainingIsActive() ? 1.5 : 1;
    var _xp_amount = 100 + (10 * _lvl);
    var _buff_duration = 2880;
    
    if (is_string(arg0))
        arg0 = __asset_get_index(arg0);
    
    scr_effect_create(arg0, _buff_duration * _multiplier);
    var _xp = scr_get_XP(_xp_amount * _multiplier);
    scr_actionsLogXP("trainXPLeif", [scr_actionsLogGetName(5376)], _xp);
    scr_dialogue_take_money(_price);
    scr_caravanFollowerPerksSetValue("Personal_Training", "perk_kd", 3);
    scr_characterStatsUpdateAdd("trainingsLeif", 1);
    scr_caravanFollowerEventLeifGiftTrainingDisable();
}

function scr_caravanFollowerPerkPersonalTrainingCooldownExists()
{
    return scr_caravanFollowerPerksGetValue("Personal_Training", "perk_kd") > 0;
}
