event_inherited();

if (object_index == o_inv_contract_grimoir && __is_undefined(ds_map_find_value(data, "is_execute")))
{
    scr_ressurection(33, 1, 1);
    
    with (o_grimoire_effect)
    {
        scr_animationCreate(x, y, 12797, -y + 18, false, true);
        scr_audio_play_at(466);
    }
    
    scr_psy_change("SanitySituational", -5, "contract_grimoir");
    scr_effect_create(choose(2765, 3653), -1);
    ds_map_set(data, "is_execute", true);
}

scr_contract_item_init();
