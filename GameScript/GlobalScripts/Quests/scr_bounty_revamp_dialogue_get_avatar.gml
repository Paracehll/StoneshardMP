function scr_bounty_revamp_dialogue_get_avatar()
{
    var _fragment = argument[0];
    var _speaker_instance = (argument_count > 1) ? argument[1] : -4;
    
    if (variable_global_exists("dialogue_current") && is_struct(global.dialogue_current) && variable_struct_exists(global.dialogue_current, "RootFragment") && global.dialogue_current.RootFragment == "bounty_revamp_guild_commissions" && dialogue_get_speaker(_fragment) == "BountyGuild")
        return [asset_get_index("s_bounty_shop_avatar"), (global.language == 3) ? "赏金商会" : "Bounty Guild"];
    
    return dialogue_get_avatar(_fragment, _speaker_instance);
}
