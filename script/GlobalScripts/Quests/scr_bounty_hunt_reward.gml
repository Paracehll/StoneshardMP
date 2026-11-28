function scr_bounty_hunt_reward()
{
    var _enemy = argument[0];
    
    if (!instance_exists(_enemy))
        exit;
    
    if (variable_instance_exists(_enemy, "bounty_pouch_rewarded"))
        exit;
    
    variable_instance_set(_enemy, "bounty_pouch_rewarded", true);
    var _bounty_obj = asset_get_index("o_inv_bounty_moneybag");
    var _basket_obj = asset_get_index("o_inv_bounty_basket");
    var _shop_obj = asset_get_index("o_inv_bounty_shop_contract");
    var _has_bag = false;
    var _has_shop = false;
    
    with (o_inv_slot)
    {
        if (variable_instance_exists(id, "owner") && instance_exists(owner) && owner.object_index == o_inventory && variable_instance_exists(id, "slotDestroyed") && !slotDestroyed)
        {
            if (object_index == _bounty_obj || object_index == _basket_obj)
                _has_bag = true;
            else if (object_index == _shop_obj)
                _has_shop = true;
        }
    }
    
    if (!_has_bag && !_has_shop)
        exit;
    
    var _is_boss = false;
    
    if (variable_instance_exists(_enemy, "isMiniboss") && _enemy.isMiniboss)
        _is_boss = true;
    
    if (!_is_boss && variable_instance_exists(_enemy, "mob_category1"))
    {
        var _cat = _enemy.mob_category1;
        
        if (_cat == "Boss" || _cat == "Cave Boss")
            _is_boss = true;
    }
    
    if (!_is_boss && variable_instance_exists(_enemy, "gain_xp") && _enemy.gain_xp >= 150)
        _is_boss = true;
    
    var _tier = 1;
    
    if (variable_instance_exists(_enemy, "Tier"))
    {
        var _t = variable_instance_get(_enemy, "Tier");
        
        if (is_real(_t))
            _tier = max(1, _t);
        else if (is_string(_t) && string_length(string_digits(_t)) > 0)
            _tier = max(1, real(string_digits(_t)));
    }
    
    var _is_summoned = object_is_ancestor(_enemy.object_index, o_summoned_entity);
    var _contract_fn = asset_get_index("scr_bounty_revamp_carried_contract");
    var _contract = (_contract_fn == -1) ? -4 : script_execute(_contract_fn);
    var _shop_ensure_fn = asset_get_index("scr_bounty_shop_item_ensure");
    
    if (instance_exists(_contract) && _shop_ensure_fn != -1)
        script_execute(_shop_ensure_fn, _contract);
    
    var _qualifies_fn = asset_get_index("scr_bounty_revamp_kill_qualifies");
    
    if (_qualifies_fn != -1 && !script_execute(_qualifies_fn, _contract, _is_summoned))
        exit;
    
    if (_has_shop)
    {
        var _shop_points_fn = asset_get_index("scr_bounty_shop_add_kill_points");
        
        if (_shop_points_fn != -1)
            script_execute(_shop_points_fn, _tier, _is_boss);
        
        var _commission_fn = asset_get_index("scr_bounty_revamp_commission_on_kill");
        var _commission_boss_fn = asset_get_index("scr_bounty_revamp_is_commission_boss");
        
        if (_commission_fn != -1 && _commission_boss_fn != -1 && instance_exists(_contract))
            script_execute(_commission_fn, _contract, _enemy, _tier, script_execute(_commission_boss_fn, _enemy));
    }
    
    if (!_has_bag)
        exit;
    
    var _faction_bonus = 0;
    
    if (variable_instance_exists(_enemy, "faction_key"))
    {
        var _faction = _enemy.faction_key;
        
        if (_faction == "Brigand" || _faction == "Proselyte" || _faction == "Vampire")
            _faction_bonus = irandom(3);
    }
    
    var _bp_ensure_fn = asset_get_index("scr_bounty_pouch_item_ensure");
    var _bp_mark_full_fn = asset_get_index("scr_bounty_pouch_mark_full");
    var _bp_random_fn = asset_get_index("scr_bounty_pouch_random_reward");
    var _bp_basket_chance_fn = asset_get_index("scr_bounty_basket_get_drop_chance");
    var _bp_basket_chance = (_bp_basket_chance_fn == -1) ? gml_Script_scr_bounty_get_chance(0.06) : script_execute(_bp_basket_chance_fn);
    var _difficulty_multiplier = gml_Script_scr_bounty_get_difficulty_multiplier();
    var _gold_chance = gml_Script_scr_bounty_get_chance(0.8);
    var _special_chance = gml_Script_scr_bounty_get_chance(0.2);
    var _full_notice_fn = asset_get_index("scr_bounty_revamp_allow_full_notice");
    
    with (o_inv_slot)
    {
        if ((object_index == _bounty_obj || object_index == _basket_obj) && variable_instance_exists(id, "owner") && instance_exists(owner) && owner.object_index == o_inventory && variable_instance_exists(id, "slotDestroyed") && !slotDestroyed)
        {
            if (_is_boss)
                _g = 5 + (_tier * 5) + irandom((_tier * 45) - 5) + _faction_bonus;
            else
                _g = 1 + (_tier * (irandom(_tier) + 1)) + irandom(_tier + 2) + _faction_bonus;
            
            _g = round(max(_g, 1));
            
            if (_bp_ensure_fn != -1)
                script_execute(_bp_ensure_fn, id);
            
            var _is_bounty_basket = object_index == _basket_obj;
            var _bp_level = ds_map_find_value_ext(data, "bp_level", 1);
            var _drop_gold = false;
            
            if (_is_bounty_basket)
            {
                if (_bp_random_fn != -1 && random(1) < _bp_basket_chance)
                    script_execute(_bp_random_fn, id, _is_boss, _tier);
            }
            else if (_bp_level >= 4)
            {
                var _reward_roll = random(1);
                _drop_gold = _reward_roll < _gold_chance;
                
                if (_bp_random_fn != -1 && _reward_roll >= (1 - _special_chance))
                    script_execute(_bp_random_fn, id, _is_boss, _tier);
            }
            else if (_bp_level == 3)
            {
                var _reward_roll = random(1);
                _drop_gold = _reward_roll < _gold_chance;
                
                if (_reward_roll >= (1 - _special_chance))
                {
                    var _old_coin_obj = asset_get_index("o_inv_old_coin");
                    var _ancient_amount = _g;
                    var _ancient_left = _ancient_amount;
                    
                    if (_old_coin_obj != -1)
                        _ancient_left = scr_container_add_gold(_ancient_amount, _old_coin_obj, 100);
                    
                    var _ancient_added = _ancient_amount - _ancient_left;
                    var _ancient_unlocked = false;
                    
                    if (_ancient_left > 0 && _bp_mark_full_fn != -1)
                        _ancient_unlocked = script_execute(_bp_mark_full_fn, id, true);
                    
                    if (_ancient_added > 0)
                    {
                        if (global.language == 3)
                            scr_actionsLogAddMessage("~y~古币钱袋：~/~ +~lg~" + string(_ancient_added) + "~/~ 古代钱币");
                        else
                            scr_actionsLogAddMessage("~y~Ancient Coin Pouch:~/~ +~lg~" + string(_ancient_added) + "~/~ Ancient Coins");
                    }
                    else if (!_ancient_unlocked && (_full_notice_fn == -1 || script_execute(_full_notice_fn, id)))
                    {
                        if (global.language == 3)
                            scr_actionsLogAddMessage("~y~古币钱袋：~/~ 没有空间容纳古代钱币，请先移出袋中的金币");
                        else
                            scr_actionsLogAddMessage("~y~Ancient Coin Pouch:~/~ no room for Ancient Coins; remove the crowns first");
                    }
                }
            }
            else
            {
                _drop_gold = true;
            }
            
            if (_drop_gold)
            {
                if (_bp_level == 2)
                    _g *= 2;
                
                _g = round(_g * _difficulty_multiplier);
                var _left = scr_container_add_gold(_g);
                var _add = _g - _left;
                
                if (_add > 0)
                {
                    if (global.language == 3)
                        scr_actionsLogAddMessage("~y~" + name + "：~/~ +~lg~" + string(_add) + "~/~ 金币");
                    else
                        scr_actionsLogAddMessage("~y~" + name + ":~/~ +~lg~" + string(_add) + "~/~ crowns");
                }
                
                var _just_unlocked = false;
                
                if (_left > 0 && _bp_mark_full_fn != -1)
                    _just_unlocked = script_execute(_bp_mark_full_fn, id, true);
                
                if (_add <= 0 && !_just_unlocked && (_full_notice_fn == -1 || script_execute(_full_notice_fn, id)))
                {
                    if (global.language == 3)
                        scr_actionsLogAddMessage("~y~" + name + "~/~ 已 ~r~装满~/~");
                    else
                        scr_actionsLogAddMessage("~y~" + name + "~/~ is ~r~full~/~");
                }
            }
        }
    }
    
    var _pity_fn = asset_get_index("scr_bounty_revamp_blueprint_on_kill");
    
    if (_pity_fn != -1 && instance_exists(_contract))
        script_execute(_pity_fn, _contract);
}
