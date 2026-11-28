with (target)
{
    if (blood_spr == 13352)
        inside_particles = 4843;
    else if (blood_spr == 3254)
        inside_particles = 2665;
    
    var _huntMaster = false;
    var _resorcefullness = false;
    var _skin_chance = 50;
    
    if (instance_exists(o_pass_skill_huntmaster))
    {
        _huntMaster = o_pass_skill_huntmaster.is_open;
        
        if (_huntMaster)
            _skin_chance = 100;
    }
    
    if (instance_exists(o_pass_skill_resourcefulness))
        _resorcefullness = o_pass_skill_resourcefulness.is_open;
    
    scr_perkTriggerCall(UnknownEnum.Value_7, id);
    minibossTrophy = -4;
    var _size = ds_list_size(loot_list_add);
    
    for (var i = 0; i < _size; i += 2)
    {
        var _chance = ds_list_find_value(loot_list_add, i + 1);
        
        if (_chance == 0 && _resorcefullness)
            _chance = _skin_chance;
        
        if (_chance > 0)
        {
            var _object_name = ds_list_find_value(loot_list_add, i);
            var _object = -1;
            
            if (Rotten_Meat_Scale == 0)
                _object = __asset_get_index(_object_name + "_rot");
            
            if (_object == -1)
                _object = __asset_get_index(_object_name);
            
            scr_loot(_object, x, y, _chance);
        }
    }
    
    can_resurrect = false;
    diss = 200;
    
    repeat (irandom_range(4, 6))
        scr_blood_emit(5, 5 + irandom(8), irandom(360), 22);
    
    var _is_skinned = false;
    var _is_hunting_secret = scr_playerPerkExists(62);
    var _is_hunters_grit = scr_atr("Hunter's Grit") > 0;
    
    if (hide_type != "" && hide_type != "N/A" && (_resorcefullness || _is_hunting_secret || _is_hunters_grit))
    {
        if (_huntMaster)
            Pelt_Durability += 25;
        
        if ((_resorcefullness && scr_chance_value(Pelt_Durability)) || (_is_hunting_secret && scr_chance_value(20)) || (_is_hunters_grit && scr_chance_value(scr_atr("Hunter's Grit"))))
        {
            var _hide_type = hide_type;
            scr_loot(__asset_get_index(hide_type), x, y, 100);
            _is_skinned = true;
            
            if (_hide_type == "o_loot_hide_wardog02" || _hide_type == "o_loot_hide_wardog03" || _hide_type == "o_loot_hide_wilddog01" || _hide_type == "o_loot_hide_wilddog02" || _hide_type == "o_loot_hide_wilddog03")
                _hide_type = "o_loot_hide_wardog01";
            
            achivmentListCheck("Master_Tracker", _hide_type);
        }
        else
        {
            scr_random_speech("noPelt", 100, 5376, true);
        }
    }
    
    _size = ds_list_size(loot_list_meat);
    
    for (var i = 0; i < _size; i += 2)
    {
        var _meat = ds_list_find_value(loot_list_meat, i);
        
        if (Rotten_Meat_Scale == 0)
            _meat += "_rot";
        else if (Fried_Meat_Scale != 0)
            _meat += "_raw";
        
        _meat = __asset_get_index(_meat);
        
        if (object_exists(_meat))
        {
            repeat (ds_list_find_value(loot_list_meat, i + 1))
                scr_loot(_meat, x, y, 100);
        }
    }
    
    if (_is_skinned || hide_type == "N/A")
    {
        var _spr = __asset_get_index(sprite_get_name(sprite_index) + "_skinned");
        
        if (_spr)
        {
            sprite_index = _spr;
            _spr = __asset_get_index(sprite_get_name(sprite_index) + "_rotten");
            
            if (_spr)
                rotten_sprite = _spr;
        }
    }
    
    if (hide_type == "" && !rotten_sprite)
    {
        repeat (10)
            scr_blood_emit(1 + random(2), 3 + random(16), (image_xscale * 180) + random(190), 0);
        
        repeat (3 + irandom(6))
        {
            with (instance_create_depth(x, y, 0, o_animalcorpsepiece))
            {
                direction = random(360);
                speed = 6 + random(10);
            }
        }
    }
}

instance_destroy();

enum UnknownEnum
{
    Value_7 = 7
}
