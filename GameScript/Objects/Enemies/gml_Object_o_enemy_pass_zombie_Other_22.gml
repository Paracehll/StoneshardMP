event_inherited();
var _chance = 2 + (3 * owner.Vitality);

if (scr_chance_value(_chance))
{
    if (ds_list_size(ownerBodyPartsList))
    {
        if (scr_instance_exists_in_list(3141))
        {
            __dsDebuggerListClear(ownerBodyPartsList);
            ds_list_add(ownerBodyPartsList, ["head", 7756, 4]);
        }
        
        var _i = irandom(ds_list_size(ownerBodyPartsList) - 1);
        var _partArray = ds_list_find_value(ownerBodyPartsList, _i);
        var _partKey = _partArray[0];
        var _partSpriteIndex = _partArray[1];
        var _partImageIndex = _partArray[2];
        
        with (owner)
        {
            if (HP <= 1)
            {
                var _image_index = image_index;
                
                if ((image_index + _partImageIndex) < image_number)
                    image_index += _partImageIndex;
                else
                    exit;
                
                HP = max_hp;
                
                with (instance_create_depth(x, y, 0, o_dead_head))
                {
                    sprite_index = _partSpriteIndex;
                    image_index = irandom(image_number - 1);
                    
                    if (!(other.drawdir > 90 && other.drawdir < 270))
                        hspeed *= -1;
                }
                
                scr_injuryChange(id, _partKey, -100, true);
                
                if (((_image_index == 0 || _image_index == 1 || _image_index == 4 || _image_index == 5) && !is_two_hand_drop && _partKey == "rhand") || (is_two_hand_drop && (_image_index == 0 || _image_index == 4) && (_partKey == "rhand" || _partKey == "lhand")))
                {
                    if (loot_script != -4)
                        script_execute(loot_script);
                    
                    if (variable_instance_exists(id, "enemyTag"))
                    {
                        var _name = name;
                        scr_param(string(enemyTag) + " NH", false);
                        name = _name;
                    }
                    
                    scr_effect_create(3141, -1, id, id);
                }
                else
                {
                    HP = max_hp;
                    MP = max_mp;
                }
                
                if (scr_actionsLogVisible())
                    scr_actionsLog((_partKey == "head") ? "zombieHead" : "zombieHand", [scr_actionsLogGetName(id)]);
                
                ds_list_delete(other.ownerBodyPartsList, _i);
            }
        }
    }
}
