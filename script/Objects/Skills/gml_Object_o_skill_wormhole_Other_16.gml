event_inherited();

if (!instance_exists(o_wormhole_mark))
    save_counter = 0;

cd_delay = save_counter > 0;
var _num = ds_list_find_index(mid_text, ds_list_find_value(global.skill_mid_text, 1));

if (save_counter == 0)
{
    sprite_index = s_skills_Wormhole;
    
    if (_num >= 0)
        ds_list_replace(mid_text, _num + 1, ds_list_find_value(global.skill_type, 1));
}
else
{
    sprite_index = s_skills_Wormhole_recast;
    
    if (_num >= 0)
        ds_list_replace(mid_text, _num + 1, ds_list_find_value(global.skill_type, 4));
    
    MPcost = 0;
    range = 0;
}
