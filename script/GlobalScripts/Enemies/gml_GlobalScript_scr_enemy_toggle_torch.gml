function scr_enemy_toggle_torch(arg0)
{
    if (!arg0)
    {
        var _spr_name = sprite_get_name(sprite_index);
        has_torch = false;
        
        if (string_count("_torch", _spr_name))
        {
            var _spr = sprite_get_index(string_replace(_spr_name, "_torch", ""), default_sprite);
            
            if (!is_o_NPC_ancestor)
            {
                set_default_sprite = true;
                unitParamName = scr_string_exclude(unitParamName, " Torch");
                scr_param(unitParamName, false);
            }
            else
            {
                scr_npc_change_sprite_idle();
            }
            
            scr_npc_change_sprite_idle(_spr);
            scr_enemy_change_skill_set(UnknownEnum.Value_1);
            scr_onUnitEffectDestroy(scr_onUnitEffectGet(id, 823), false);
            scr_onUnitEffectDestroy(scr_onUnitEffectGet(id, 513), false);
        }
    }
    else
    {
        if (object_is(object_index, 4612) && time_period_morning != do_patrolling)
            return -4;
        
        var _spr = __asset_get_index(sprite_get_name(default_sprite) + "_torch");
        
        if (_spr != -1 || has_torch)
        {
            unitParamName += " Torch";
            var _name = name;
            var _desc = desc;
            
            if (!is_o_NPC_ancestor)
                scr_param(unitParamName, false);
            
            name = _name;
            desc = _desc;
            has_torch = true;
            
            if (_spr != -1)
            {
                scr_npc_change_sprite_idle(_spr);
                
                if (!is_o_NPC_ancestor)
                    set_default_sprite = false;
            }
            
            scr_enemy_change_skill_set(UnknownEnum.Value_2);
            scr_onUnitEffectCreate(id, 823, -58, 12, -13);
            scr_onUnitEffectCreate(id, 513, -1, 12, -13);
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
