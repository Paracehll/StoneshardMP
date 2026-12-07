global.__dialogue_flow_data.runaway_enchanter = 
{
    RootFragment: "runaway_enchanter",
    Monologue: false,
    Fragments: 
    {
        runaway_enchanter: "condition_CND_toLeave",
        condition_CND_toLeave: ["Cnd_ToLeave_positive", "Cnd_ToLeave_negative"],
        Cnd_ToLeave_positive: "mod_re_runaway_enchanter_leave_gretting",
        mod_re_runaway_enchanter_leave_gretting: "@dialogue_end",
        Cnd_ToLeave_negative: "condition_CND_firstMeet",
        condition_CND_firstMeet: ["Cnd_firstMeet_positive", "Cnd_firstMeet_negative"],
        Cnd_firstMeet_positive: "mod_re_runaway_enchanter_intro",
        mod_re_runaway_enchanter_intro: "mod_re_runaway_enchanter_pc_who",
        mod_re_runaway_enchanter_pc_who: "mod_re_runaway_enchanter_intro_2",
        mod_re_runaway_enchanter_intro_2: "mod_re_runaway_enchanter_pc_whatmagic",
        mod_re_runaway_enchanter_pc_whatmagic: "mod_re_runaway_enchanter_intro_3",
        mod_re_runaway_enchanter_intro_3: "mod_re_runaway_enchanter_pc_welldone",
        mod_re_runaway_enchanter_pc_welldone: "mod_re_runaway_enchanter_gretting",
        Cnd_firstMeet_negative: "condition_CND_curseScroll",
        condition_CND_curseScroll: ["Cnd_curseScroll_positive", "Cnd_curseScroll_negative"],
        Cnd_curseScroll_positive: "mod_re_enchant_cursed_item_intro",
        mod_re_enchant_cursed_item_intro: "mod_re_enchant_cursed_item_intro_2",
        mod_re_enchant_cursed_item_intro_2: "mod_re_runaway_enchanter_gretting",
        Cnd_curseScroll_negative: ["mod_re_runaway_enchanter_gretting1", "mod_re_runaway_enchanter_gretting2", "mod_re_runaway_enchanter_gretting3"],
        mod_re_runaway_enchanter_gretting1: "mod_re_runaway_enchanter_gretting",
        mod_re_runaway_enchanter_gretting2: "mod_re_runaway_enchanter_gretting",
        mod_re_runaway_enchanter_gretting3: "mod_re_runaway_enchanter_gretting",
        miniquest_inquiry: "mod_re_intro_miniquest",
        mod_re_intro_miniquest: "mod_re_miniquest_pc_aqua_vitae",
        mod_re_miniquest_pc_aqua_vitae: "mod_re_intro_miniquest_aqua_vitae",
        mod_re_intro_miniquest_aqua_vitae: "mod_re_intro_miniquest_pc_whattodo",
        mod_re_intro_miniquest_pc_whattodo: "mod_re_intro_miniquest_artifacts",
        mod_re_intro_miniquest_artifacts: "mod_re_intro_miniquest_pc_what_rewards",
        mod_re_intro_miniquest_pc_what_rewards: "mod_re_intro_miniquest_extra_enchantment",
        mod_re_intro_miniquest_extra_enchantment: ["miniquest_accept", "miniquest_reject"],
        miniquest_reject: "@dialogue_end",
        miniquest_accept: "instruction_INS_startMiniquest",
        instruction_INS_startMiniquest: "@dialogue_end",
        miniquest_complete: "mod_re_check_miniquest",
        mod_re_check_miniquest: ["mod_re_miniquest_pc_found_gwynnel_elixir", "mod_re_miniquest_pc_found_cleansing_goblet", "mod_re_miniquest_pc_found_blessed_aquamanile", "mod_re_miniquest_pc_found_snake_mother"],
        mod_re_miniquest_pc_found_gwynnel_elixir: "instruction_INS_takeGwynnelElixir",
        instruction_INS_takeGwynnelElixir: "mod_re_check_miniquest_gwynnel_elixir",
        mod_re_check_miniquest_gwynnel_elixir: "instruction_INS_GwynnelElixirEffect",
        instruction_INS_GwynnelElixirEffect: "mod_re_intro_extra_enchantment",
        mod_re_intro_extra_enchantment: ["mod_re_nice_deal", "leave"],
        custom_agree: "@dialogue_end",
        mod_re_miniquest_pc_found_cleansing_goblet: "instruction_INS_takeCleansingGoblet",
        instruction_INS_takeCleansingGoblet: "mod_re_check_miniquest_cleansing_goblet",
        mod_re_check_miniquest_cleansing_goblet: "instruction_INS_questFinish",
        instruction_INS_questFinish: "mod_re_intro_extra_enchantment",
        mod_re_miniquest_pc_found_blessed_aquamanile: "instruction_INS_takeBlessedAquamanile",
        instruction_INS_takeBlessedAquamanile: "mod_re_check_miniquest_blessed_aquamanile",
        mod_re_check_miniquest_blessed_aquamanile: "instruction_INS_questFinish",
        mod_re_miniquest_pc_found_snake_mother: "instruction_INS_takeSnakeMother",
        instruction_INS_takeSnakeMother: "mod_re_check_miniquest_snake_mother",
        mod_re_check_miniquest_snake_mother: "instruction_INS_questFinish",
        mod_re_runaway_enchanter_secret_agreement_1_pc: "mod_re_runaway_enchanter_secret_agreement_1",
        mod_re_runaway_enchanter_secret_agreement_1: "mod_re_runaway_enchanter_secret_agreement_2_pc",
        mod_re_runaway_enchanter_secret_agreement_2_pc: "mod_re_runaway_enchanter_secret_agreement_2",
        mod_re_runaway_enchanter_secret_agreement_2: "mod_re_runaway_enchanter_secret_agreement_3_pc",
        mod_re_runaway_enchanter_secret_agreement_3_pc: "mod_re_runaway_enchanter_secret_agreement_3",
        mod_re_runaway_enchanter_secret_agreement_3: "mod_re_runaway_enchanter_secret_agreement_4_pc",
        mod_re_runaway_enchanter_secret_agreement_4_pc: "mod_re_runaway_enchanter_secret_agreement_4",
        mod_re_runaway_enchanter_secret_agreement_4: "mod_re_runaway_enchanter_secret_agreement_5_pc",
        mod_re_runaway_enchanter_secret_agreement_5_pc: "mod_re_runaway_enchanter_secret_agreement_5",
        mod_re_runaway_enchanter_secret_agreement_5: "mod_re_runaway_enchanter_secret_agreement_6_pc",
        mod_re_runaway_enchanter_secret_agreement_6_pc: "instruction_INS_secretAgreement",
        instruction_INS_secretAgreement: "@dialogue_end",
        mod_re_runaway_enchanter_gretting: "hub",
        hub: ["instruction_INS_checkMoney", "Hub_extraEnchant", "miniquest_inquiry", "miniquest_complete", "mod_re_runaway_enchanter_secret_agreement_1_pc", "leave"],
        leave: "@dialogue_end",
        instruction_INS_checkMoney: "condition_CND_discount",
        condition_CND_discount: ["mod_re_want_to_enchant_pc_discount", "mod_re_want_to_enchant_pc"],
        mod_re_want_to_enchant_pc_discount: "instruction_INS_baseEnchant",
        mod_re_want_to_enchant_pc: "instruction_INS_baseEnchant",
        instruction_INS_baseEnchant: "mod_re_runaway_enchanter_ask_which_metatype",
        mod_re_runaway_enchanter_ask_which_metatype: ["mod_re_runaway_enchanter_pc_weapon", "mod_re_runaway_enchanter_pc_armor_or_jewelry", "mod_re_pc_cancel"],
        mod_re_pc_cancel: "mod_re_runaway_enchanter_gretting",
        mod_re_runaway_enchanter_pc_weapon: "mod_re_runaway_enchanter_ask_which_enchantment_weapon",
        mod_re_runaway_enchanter_pc_armor_or_jewelry: "mod_re_runaway_enchanter_ask_which_enchantment_armor",
        mod_re_runaway_enchanter_ask_which_enchantment_weapon: [],
        mod_re_runaway_enchanter_ask_which_enchantment_armor: [],
        Hub_extraEnchant: "instruction_INS_checkMoneyExtra",
        instruction_INS_checkMoneyExtra: "condition_CND_discountExtra",
        condition_CND_discountExtra: ["mod_re_want_extra_enchantment_discount", "mod_re_want_extra_enchantment"],
        mod_re_want_extra_enchantment_discount: "instruction_INS_extraEnchant",
        mod_re_want_extra_enchantment: "instruction_INS_extraEnchant",
        instruction_INS_extraEnchant: "mod_re_want_extra_enchantment_check_ruby",
        mod_re_want_extra_enchantment_check_ruby: ["mod_re_want_extra_enchantment_check_ruby_pc_1", "mod_re_want_extra_enchantment_check_ruby_pc_2"],
        mod_re_want_extra_enchantment_check_ruby_pc_2: "mod_re_runaway_enchanter_gretting",
        mod_re_want_extra_enchantment_check_ruby_pc_1: "mod_re_runaway_enchanter_ask_which_metatype"
    },
    Specs: 
    {
        Cnd_ToLeave_positive: 
        {
            hub: true
        },
        Cnd_ToLeave_negative: 
        {
            hub: true
        },
        Cnd_firstMeet_positive: 
        {
            hub: true
        },
        Cnd_firstMeet_negative: 
        {
            hub: true
        },
        Cnd_curseScroll_positive: 
        {
            hub: true
        },
        Cnd_curseScroll_negative: 
        {
            hub: true,
            randomizer: true
        },
        hub: 
        {
            hub: true
        },
        leave: 
        {
            generic: true
        },
        custom_agree: 
        {
            generic: true
        },
        miniquest_inquiry: 
        {
            generic: true
        },
        miniquest_accept: 
        {
            generic: true
        },
        miniquest_reject: 
        {
            generic: true
        },
        miniquest_complete: 
        {
            generic: true
        },
        instruction_INS_startMiniquest: 
        {
            action: true
        },
        mod_re_miniquest_pc_aqua_vitae: 
        {
            technical: true
        },
        mod_re_intro_miniquest_pc_whattodo: 
        {
            technical: true
        },
        mod_re_intro_miniquest_pc_what_rewards: 
        {
            technical: true
        },
        Hub_extraEnchant: 
        {
            hub: true
        }
    },
    Scripts: 
    {
        condition_CND_toLeave: function()
        {
            with (owner)
                return time_period == 2 || time_period == 3;
        },
        
        condition_CND_firstMeet: function()
        {
            return scr_dialogue_uncomplete("mod_re_runaway_enchanter_intro");
        },
        
        condition_CND_curseScroll: function()
        {
            with (owner)
            {
                var _reputation = scr_globaltile_get("reputation", village_xy[0], village_xy[1]);
                return _reputation >= 3000 && scr_quest_get_complete("mod_re_cure_elm") && scr_dialogue_complete("cursescroll_ready_to_sell") && scr_dialogue_uncomplete("mod_re_enchant_cursed_item_intro");
            }
        },
        
        embedded_miniquest_inquiry: function()
        {
            return !scr_quest_get_started("mod_re_cure_elm");
        },
        
        embedded_miniquest_complete: function()
        {
            return scr_quest_get_started("mod_re_cure_elm") && !scr_quest_get_complete("mod_re_cure_elm");
        },
        
        embedded_mod_re_runaway_enchanter_secret_agreement_1_pc: function()
        {
            return gml_Script_scr_mod_can_talk_secret();
        },
        
        instruction_INS_startMiniquest: function()
        {
            gml_Script_scr_mod_init_elm_quest();
            gml_Script_scr_mod_elm_miniquest();
        },
        
        instruction_INS_checkMoney: function()
        {
            scr_dialogue_set_option_lock("mod_re_want_to_enchant_pc_discount", !scr_npc_check_gold(200));
            scr_dialogue_set_option_lock("mod_re_want_to_enchant_pc", !scr_npc_check_gold(400));
        },
        
        instruction_INS_checkMoneyExtra: function()
        {
            scr_dialogue_set_option_lock("mod_re_want_extra_enchantment_discount", !scr_npc_check_gold(350));
            scr_dialogue_set_option_lock("mod_re_want_extra_enchantment", !scr_npc_check_gold(700));
        },
        
        condition_CND_discount: function()
        {
            return scr_dialogue_complete("mod_re_runaway_enchanter_secret_agreement");
        },
        
        condition_CND_discountExtra: function()
        {
            return scr_dialogue_complete("mod_re_runaway_enchanter_secret_agreement");
        },
        
        instruction_INS_baseEnchant: function()
        {
            gml_Script_scr_mod_elm_do_extra_enchantment(false);
        },
        
        embedded_Hub_extraEnchant: function()
        {
            var _timestamp, _daysPassed;
            
            with (owner)
            {
                _timestamp = scr_npc_get_global_info("gwynnel_elixir_effect_timestamp");
                _daysPassed = scr_timeGetPassed(_timestamp, 3);
            }
            
            if (scr_quest_get_complete("mod_re_cure_elm"))
                return true;
            else if (_timestamp != 0 && _daysPassed < 7)
                return true;
            else
                return false;
        },
        
        instruction_INS_extraEnchant: function()
        {
            gml_Script_scr_mod_elm_do_extra_enchantment(true);
        },
        
        embedded_mod_re_want_extra_enchantment_check_ruby_pc_1: function()
        {
            return scr_instance_exists_item(5129);
        },
        
        embedded_mod_re_miniquest_pc_found_gwynnel_elixir: function()
        {
            return scr_instance_exists_item(5195);
        },
        
        instruction_INS_takeGwynnelElixir: function()
        {
            scr_delete_item(5195);
        },
        
        instruction_INS_GwynnelElixirEffect: function()
        {
            gml_Script_scr_mod_re_gwynnel_elixir_effect();
        },
        
        embedded_mod_re_miniquest_pc_found_cleansing_goblet: function()
        {
            return scr_instance_exists_item(2891) || scr_instance_exists_item(8464);
        },
        
        instruction_INS_takeCleansingGoblet: function()
        {
            if (scr_instance_exists_item(2891))
                scr_delete_item(2891);
            else if (scr_instance_exists_item(8464))
                scr_delete_item(8464);
        },
        
        instruction_INS_questFinish: function()
        {
            scr_quest_set_progress("mod_re_cure_elm", "mod_re_find_artifacts", 1);
            scr_quest_set_complete("mod_re_cure_elm");
        },
        
        embedded_mod_re_miniquest_pc_found_blessed_aquamanile: function()
        {
            return scr_instance_exists_item(8878);
        },
        
        instruction_INS_takeBlessedAquamanile: function()
        {
            scr_delete_item(8878);
        },
        
        embedded_mod_re_miniquest_pc_found_snake_mother: function()
        {
            return scr_instance_exists_item(6889);
        },
        
        instruction_INS_takeSnakeMother: function()
        {
            scr_delete_item(6889);
        },
        
        instruction_INS_secretAgreement: function()
        {
            gml_Script_scr_mod_secret_agreement();
        }
    },
    Speakers: 
    {
        Elm: ["mod_re_runaway_enchanter_intro", "mod_re_runaway_enchanter_intro_2", "mod_re_runaway_enchanter_intro_3", "mod_re_runaway_enchanter_gretting1", "mod_re_runaway_enchanter_gretting2", "mod_re_runaway_enchanter_gretting3", "mod_re_enchant_cursed_item_intro", "mod_re_enchant_cursed_item_intro_2", "mod_re_runaway_enchanter_gretting", "mod_re_intro_miniquest", "mod_re_intro_miniquest_aqua_vitae", "mod_re_intro_miniquest_artifacts", "mod_re_intro_miniquest_extra_enchantment", "mod_re_runaway_enchanter_secret_agreement_1", "mod_re_runaway_enchanter_secret_agreement_2", "mod_re_runaway_enchanter_secret_agreement_3", "mod_re_runaway_enchanter_secret_agreement_4", "mod_re_runaway_enchanter_secret_agreement_5"],
        Player: ["mod_re_runaway_enchanter_pc_who", "mod_re_runaway_enchanter_pc_whatmagic", "mod_re_runaway_enchanter_pc_welldone", "mod_re_miniquest_pc_aqua_vitae", "mod_re_intro_miniquest_pc_whattodo", "mod_re_intro_miniquest_pc_what_rewards", "mod_re_runaway_enchanter_secret_agreement_1_pc", "mod_re_runaway_enchanter_secret_agreement_2_pc", "mod_re_runaway_enchanter_secret_agreement_3_pc", "mod_re_runaway_enchanter_secret_agreement_4_pc", "mod_re_runaway_enchanter_secret_agreement_5_pc", "mod_re_runaway_enchanter_secret_agreement_6_pc"]
    }
};
var _weapon_effs = ["Lifesteal", "Manasteal", "Bleeding_Chance", "Daze_Chance", "Stun_Chance", "Knockback_Chance", "Fire_Damage", "Frost_Damage", "Poison_Damage", "Shock_Damage", "Caustic_Damage", "Weapon_Damage", "Armor_Damage", "Bodypart_Damage", "Magic_Power", "Skills_Energy_Cost", "Spells_Energy_Cost", "Cooldown_Reduction", "PRR", "Block_Power", "CTA", "Hit_Chance", "CRT", "CRTD", "FMB", "Armor_Piercing"];
var _Fragments = variable_struct_get(global.__dialogue_flow_data.runaway_enchanter, "Fragments");
var _Scripts = variable_struct_get(global.__dialogue_flow_data.runaway_enchanter, "Scripts");
var _Specs = variable_struct_get(global.__dialogue_flow_data.runaway_enchanter, "Specs");
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_weapon_Block_Power");
variable_struct_set(_Fragments, "mod_re_enchantment_weapon_Block_Power", "instruction_INS_weapon_Block_Power");
variable_struct_set(_Fragments, "instruction_INS_weapon_Block_Power", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_weapon_Block_Power", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Block_Power");
});
variable_struct_set(_Specs, "instruction_INS_weapon_Block_Power", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Lifesteal");
variable_struct_set(_Fragments, "mod_re_enchantment_Lifesteal", "instruction_INS_Lifesteal");
variable_struct_set(_Fragments, "instruction_INS_Lifesteal", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Lifesteal", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Lifesteal");
});
variable_struct_set(_Specs, "instruction_INS_Lifesteal", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Manasteal");
variable_struct_set(_Fragments, "mod_re_enchantment_Manasteal", "instruction_INS_Manasteal");
variable_struct_set(_Fragments, "instruction_INS_Manasteal", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Manasteal", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Manasteal");
});
variable_struct_set(_Specs, "instruction_INS_Manasteal", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Bleeding_Chance");
variable_struct_set(_Fragments, "mod_re_enchantment_Bleeding_Chance", "instruction_INS_Bleeding_Chance");
variable_struct_set(_Fragments, "instruction_INS_Bleeding_Chance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Bleeding_Chance", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Bleeding_Chance");
});
variable_struct_set(_Specs, "instruction_INS_Bleeding_Chance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Daze_Chance");
variable_struct_set(_Fragments, "mod_re_enchantment_Daze_Chance", "instruction_INS_Daze_Chance");
variable_struct_set(_Fragments, "instruction_INS_Daze_Chance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Daze_Chance", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Daze_Chance");
});
variable_struct_set(_Specs, "instruction_INS_Daze_Chance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Stun_Chance");
variable_struct_set(_Fragments, "mod_re_enchantment_Stun_Chance", "instruction_INS_Stun_Chance");
variable_struct_set(_Fragments, "instruction_INS_Stun_Chance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Stun_Chance", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Stun_Chance");
});
variable_struct_set(_Specs, "instruction_INS_Stun_Chance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Knockback_Chance");
variable_struct_set(_Fragments, "mod_re_enchantment_Knockback_Chance", "instruction_INS_Knockback_Chance");
variable_struct_set(_Fragments, "instruction_INS_Knockback_Chance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Knockback_Chance", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Knockback_Chance");
});
variable_struct_set(_Specs, "instruction_INS_Knockback_Chance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Fire_Damage");
variable_struct_set(_Fragments, "mod_re_enchantment_Fire_Damage", "instruction_INS_Fire_Damage");
variable_struct_set(_Fragments, "instruction_INS_Fire_Damage", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Fire_Damage", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Fire_Damage");
});
variable_struct_set(_Specs, "instruction_INS_Fire_Damage", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Frost_Damage");
variable_struct_set(_Fragments, "mod_re_enchantment_Frost_Damage", "instruction_INS_Frost_Damage");
variable_struct_set(_Fragments, "instruction_INS_Frost_Damage", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Frost_Damage", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Frost_Damage");
});
variable_struct_set(_Specs, "instruction_INS_Frost_Damage", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Poison_Damage");
variable_struct_set(_Fragments, "mod_re_enchantment_Poison_Damage", "instruction_INS_Poison_Damage");
variable_struct_set(_Fragments, "instruction_INS_Poison_Damage", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Poison_Damage", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Poison_Damage");
});
variable_struct_set(_Specs, "instruction_INS_Poison_Damage", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Shock_Damage");
variable_struct_set(_Fragments, "mod_re_enchantment_Shock_Damage", "instruction_INS_Shock_Damage");
variable_struct_set(_Fragments, "instruction_INS_Shock_Damage", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Shock_Damage", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Shock_Damage");
});
variable_struct_set(_Specs, "instruction_INS_Shock_Damage", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Caustic_Damage");
variable_struct_set(_Fragments, "mod_re_enchantment_Caustic_Damage", "instruction_INS_Caustic_Damage");
variable_struct_set(_Fragments, "instruction_INS_Caustic_Damage", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Caustic_Damage", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Caustic_Damage");
});
variable_struct_set(_Specs, "instruction_INS_Caustic_Damage", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Weapon_Damage");
variable_struct_set(_Fragments, "mod_re_enchantment_Weapon_Damage", "instruction_INS_Weapon_Damage");
variable_struct_set(_Fragments, "instruction_INS_Weapon_Damage", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Weapon_Damage", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Weapon_Damage");
});
variable_struct_set(_Specs, "instruction_INS_Weapon_Damage", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Armor_Damage");
variable_struct_set(_Fragments, "mod_re_enchantment_Armor_Damage", "instruction_INS_Armor_Damage");
variable_struct_set(_Fragments, "instruction_INS_Armor_Damage", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Armor_Damage", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Armor_Damage");
});
variable_struct_set(_Specs, "instruction_INS_Armor_Damage", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Bodypart_Damage");
variable_struct_set(_Fragments, "mod_re_enchantment_Bodypart_Damage", "instruction_INS_Bodypart_Damage");
variable_struct_set(_Fragments, "instruction_INS_Bodypart_Damage", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Bodypart_Damage", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Bodypart_Damage");
});
variable_struct_set(_Specs, "instruction_INS_Bodypart_Damage", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Magic_Power");
variable_struct_set(_Fragments, "mod_re_enchantment_Magic_Power", "instruction_INS_Magic_Power");
variable_struct_set(_Fragments, "instruction_INS_Magic_Power", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Magic_Power", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Magic_Power");
});
variable_struct_set(_Specs, "instruction_INS_Magic_Power", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Skills_Energy_Cost");
variable_struct_set(_Fragments, "mod_re_enchantment_Skills_Energy_Cost", "instruction_INS_Skills_Energy_Cost");
variable_struct_set(_Fragments, "instruction_INS_Skills_Energy_Cost", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Skills_Energy_Cost", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Skills_Energy_Cost");
});
variable_struct_set(_Specs, "instruction_INS_Skills_Energy_Cost", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Spells_Energy_Cost");
variable_struct_set(_Fragments, "mod_re_enchantment_Spells_Energy_Cost", "instruction_INS_Spells_Energy_Cost");
variable_struct_set(_Fragments, "instruction_INS_Spells_Energy_Cost", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Spells_Energy_Cost", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Spells_Energy_Cost");
});
variable_struct_set(_Specs, "instruction_INS_Spells_Energy_Cost", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Cooldown_Reduction");
variable_struct_set(_Fragments, "mod_re_enchantment_Cooldown_Reduction", "instruction_INS_Cooldown_Reduction");
variable_struct_set(_Fragments, "instruction_INS_Cooldown_Reduction", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Cooldown_Reduction", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Cooldown_Reduction");
});
variable_struct_set(_Specs, "instruction_INS_Cooldown_Reduction", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_PRR");
variable_struct_set(_Fragments, "mod_re_enchantment_PRR", "instruction_INS_PRR");
variable_struct_set(_Fragments, "instruction_INS_PRR", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_PRR", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "PRR");
});
variable_struct_set(_Specs, "instruction_INS_PRR", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_CTA");
variable_struct_set(_Fragments, "mod_re_enchantment_CTA", "instruction_INS_CTA");
variable_struct_set(_Fragments, "instruction_INS_CTA", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_CTA", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "CTA");
});
variable_struct_set(_Specs, "instruction_INS_CTA", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Hit_Chance");
variable_struct_set(_Fragments, "mod_re_enchantment_Hit_Chance", "instruction_INS_Hit_Chance");
variable_struct_set(_Fragments, "instruction_INS_Hit_Chance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Hit_Chance", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Hit_Chance");
});
variable_struct_set(_Specs, "instruction_INS_Hit_Chance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_CRT");
variable_struct_set(_Fragments, "mod_re_enchantment_CRT", "instruction_INS_CRT");
variable_struct_set(_Fragments, "instruction_INS_CRT", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_CRT", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "CRT");
});
variable_struct_set(_Specs, "instruction_INS_CRT", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_CRTD");
variable_struct_set(_Fragments, "mod_re_enchantment_CRTD", "instruction_INS_CRTD");
variable_struct_set(_Fragments, "instruction_INS_CRTD", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_CRTD", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "CRTD");
});
variable_struct_set(_Specs, "instruction_INS_CRTD", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_FMB");
variable_struct_set(_Fragments, "mod_re_enchantment_FMB", "instruction_INS_FMB");
variable_struct_set(_Fragments, "instruction_INS_FMB", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_FMB", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "FMB");
});
variable_struct_set(_Specs, "instruction_INS_FMB", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_enchantment_Armor_Piercing");
variable_struct_set(_Fragments, "mod_re_enchantment_Armor_Piercing", "instruction_INS_Armor_Piercing");
variable_struct_set(_Fragments, "instruction_INS_Armor_Piercing", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Armor_Piercing", function()
{
    gml_Script_scr_mod_enchant_specify("Weapon", "Armor_Piercing");
});
variable_struct_set(_Specs, "instruction_INS_Armor_Piercing", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_armor_Block_Power");
variable_struct_set(_Fragments, "mod_re_enchantment_armor_Block_Power", "instruction_INS_armor_Block_Power");
variable_struct_set(_Fragments, "instruction_INS_armor_Block_Power", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_armor_Block_Power", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Block_Power");
});
variable_struct_set(_Specs, "instruction_INS_armor_Block_Power", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_HP");
variable_struct_set(_Fragments, "mod_re_enchantment_HP", "instruction_INS_HP");
variable_struct_set(_Fragments, "instruction_INS_HP", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_HP", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "HP");
});
variable_struct_set(_Specs, "instruction_INS_HP", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_MP");
variable_struct_set(_Fragments, "mod_re_enchantment_MP", "instruction_INS_MP");
variable_struct_set(_Fragments, "instruction_INS_MP", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_MP", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "MP");
});
variable_struct_set(_Specs, "instruction_INS_MP", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Health_Restoration");
variable_struct_set(_Fragments, "mod_re_enchantment_Health_Restoration", "instruction_INS_Health_Restoration");
variable_struct_set(_Fragments, "instruction_INS_Health_Restoration", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Health_Restoration", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Health_Restoration");
});
variable_struct_set(_Specs, "instruction_INS_Health_Restoration", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_MP_Restoration");
variable_struct_set(_Fragments, "mod_re_enchantment_MP_Restoration", "instruction_INS_MP_Restoration");
variable_struct_set(_Fragments, "instruction_INS_MP_Restoration", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_MP_Restoration", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "MP_Restoration");
});
variable_struct_set(_Specs, "instruction_INS_MP_Restoration", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_EVS");
variable_struct_set(_Fragments, "mod_re_enchantment_EVS", "instruction_INS_EVS");
variable_struct_set(_Fragments, "instruction_INS_EVS", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_EVS", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "EVS");
});
variable_struct_set(_Specs, "instruction_INS_EVS", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Fortitude");
variable_struct_set(_Fragments, "mod_re_enchantment_Fortitude", "instruction_INS_Fortitude");
variable_struct_set(_Fragments, "instruction_INS_Fortitude", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Fortitude", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Fortitude");
});
variable_struct_set(_Specs, "instruction_INS_Fortitude", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Healing_Received");
variable_struct_set(_Fragments, "mod_re_enchantment_Healing_Received", "instruction_INS_Healing_Received");
variable_struct_set(_Fragments, "instruction_INS_Healing_Received", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Healing_Received", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Healing_Received");
});
variable_struct_set(_Specs, "instruction_INS_Healing_Received", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Slashing_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Slashing_Resistance", "instruction_INS_Slashing_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Slashing_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Slashing_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Slashing_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Slashing_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Piercing_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Piercing_Resistance", "instruction_INS_Piercing_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Piercing_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Piercing_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Piercing_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Piercing_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Blunt_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Blunt_Resistance", "instruction_INS_Blunt_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Blunt_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Blunt_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Blunt_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Blunt_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Rending_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Rending_Resistance", "instruction_INS_Rending_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Rending_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Rending_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Rending_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Rending_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Unholy_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Unholy_Resistance", "instruction_INS_Unholy_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Unholy_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Unholy_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Unholy_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Unholy_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Stun_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Stun_Resistance", "instruction_INS_Stun_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Stun_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Stun_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Stun_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Stun_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Knockback_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Knockback_Resistance", "instruction_INS_Knockback_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Knockback_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Knockback_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Knockback_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Knockback_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Bleeding_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Bleeding_Resistance", "instruction_INS_Bleeding_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Bleeding_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Bleeding_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Bleeding_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Bleeding_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Physical_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Physical_Resistance", "instruction_INS_Physical_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Physical_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Physical_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Physical_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Physical_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Nature_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Nature_Resistance", "instruction_INS_Nature_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Nature_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Nature_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Nature_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Nature_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Magic_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Magic_Resistance", "instruction_INS_Magic_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Magic_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Magic_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Magic_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Magic_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_enchantment_Pain_Resistance");
variable_struct_set(_Fragments, "mod_re_enchantment_Pain_Resistance", "instruction_INS_Pain_Resistance");
variable_struct_set(_Fragments, "instruction_INS_Pain_Resistance", "@dialogue_end");
variable_struct_set(_Scripts, "instruction_INS_Pain_Resistance", function()
{
    gml_Script_scr_mod_enchant_specify("Armor", "Pain_Resistance");
});
variable_struct_set(_Specs, "instruction_INS_Pain_Resistance", 
{
    action: true
});
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_weapon, "mod_re_pc_cancel");
array_push(_Fragments.mod_re_runaway_enchanter_ask_which_enchantment_armor, "mod_re_pc_cancel");
