if (create_corpse)
{
    scr_actionsLog("playerDeath", [scr_actionsLogGetNameVariable(id)]);
    
    with (instance_create_depth(x, y, 0, o_player_corpse))
    {
        sprite_index = __asset_get_index(scr_atr("CorpseSprite"));
        image_xscale = other.image_xscale;
    }
    
    audio_play_sound(special_death_sound, 2, 0);
    
    if (instance_exists(o_vampire_archont_beast))
        audio_play_sound(choose(snd_archon_laugh_kill_1, snd_archon_laugh_kill_2), 4, 0);
    
    if (isGround == -1)
        audio_play_sound(snd_death_water, 3, 0);
    else
        audio_play_sound(death_sound, 3, 0);
    
    audio_group_set_gain(1, 0, 2000);
    audio_group_set_gain(4, 0, 2000);
    audio_group_set_gain(3, 0, 2000);
    audio_group_set_gain(1, 0, 2000);
    audio_group_set_gain(4, 0, 2000);
    audio_group_set_gain(3, 0, 2000);
}

instance_destroy(o_contract_button);
instance_destroy(o_dialogRender);
instance_destroy(o_dialogue);
scr_guiBaseContainersClear();
scr_escapeButtonListClear();

with (o_perks)
    instance_destroy();

with (o_floor_target)
    instance_destroy();

with (o_tile_transition)
    instance_destroy();

with (o_cutscene_controller)
    instance_destroy();

with (o_invisible_skill)
{
    play_cancel_sound = false;
    event_user(15);
}

with (c_abstract_states)
    instance_destroy();

scr_playerSpriteDelete();
scr_onUnitEffectsDestroy();

repeat (ds_list_size(animations_list))
    instance_destroy(ds_list_find_value(animations_list, 0));

global.HP = 0;
global.inv_select = false;
global.skill_select = false;
global.skill_activate = false;
global.skill_can_cast = true;
