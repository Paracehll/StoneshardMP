using System;
using System.Diagnostics;
using System.Reflection;
using System.Runtime.CompilerServices;
using Microsoft.CodeAnalysis;
using ModShardLauncher;
using ModShardLauncher.Mods;
using UndertaleModLib.Models;

[assembly: CompilationRelaxations(8)]
[assembly: RuntimeCompatibility(WrapNonExceptionThrows = true)]
[assembly: Debuggable(DebuggableAttribute.DebuggingModes.IgnoreSymbolStoreSequencePoints)]
[assembly: AssemblyVersion("0.0.0.0")]
[module: RefSafetyRules(11)]
namespace Microsoft.CodeAnalysis
{
	[CompilerGenerated]
	[Microsoft.CodeAnalysis.Embedded]
	internal sealed class EmbeddedAttribute : Attribute
	{
	}
}
namespace System.Runtime.CompilerServices
{
	[CompilerGenerated]
	[Microsoft.CodeAnalysis.Embedded]
	[AttributeUsage(AttributeTargets.Module, AllowMultiple = false, Inherited = false)]
	internal sealed class RefSafetyRulesAttribute : Attribute
	{
		public readonly int Version;

		public RefSafetyRulesAttribute(int P_0)
		{
			Version = P_0;
		}
	}
}
namespace UI_Plus
{
	public class ScriptSet
	{
		public string Name;

		public string File;

		public EventType Type;

		public uint Subtype;

		public ScriptSet(string myName, string myFile, EventType myType = 0u, uint mySubtype = 0u)
		{
			//IL_0015: Unknown result type (might be due to invalid IL or missing references)
			//IL_0016: Unknown result type (might be due to invalid IL or missing references)
			Name = myName;
			File = myFile;
			Type = myType;
			Subtype = mySubtype;
		}
	}
	public class UI_Plus : Mod
	{
		public override string Author => "iamyoyoman";

		public override string Name => "UI+";

		public override string Description => "Adds new UI elements and QOL improvements.";

		public override string Version => "2.3.1";

		public override void PatchMod()
		{
			//IL_0bc8: Unknown result type (might be due to invalid IL or missing references)
			Msl.AddCreditDisclaimerRoom(((Mod)this).Name, new string[1] { ((Mod)this).Author });
			CreateGameObject("o_settings_UIP", "s_settings_button_down", "o_settings_tab");
			CreateGameObject("o_checkbox_UIP_ammocount", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_hitcount", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_getsome", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_triggertime", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_indi_stagg", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_indi_immob", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_indi_bleed", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_gear_comp", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_clock", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_hunger", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_thirst", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_craftingbutton", "s_point", "o_checkbox");
			CreateGameObject("o_checkbox_UIP_ruler", "s_point", "o_checkbox");
			CreateGameObject("o_combobox_UIP_colorbar", "s_point", "o_combobox");
			CreateGameObject("o_combobox_UIP_second_skill_bar", "s_point", "o_combobox");
			CreateGameObject("o_combobox_UIP_shieldbar", "s_point", "o_combobox");
			CreateGameObject("o_combobox_UIP_bookbar", "s_point", "o_combobox");
			CreateGameObject("o_UIP_slider", "s_music_slide", "o_slider");
			CreateGameObject("o_UIP_speedslider_gain", "s_music_slide", "o_UIP_slider");
			CreateGameObject("o_UIP_speedslider_other", "s_music_slide", "o_UIP_slider");
			CreateGameObject("o_UIP_bothbar_container", "s_UIP_bothbar_container", "o_guiContainer", persistent: true, awake: false);
			CreateGameObject("o_UIP_blockbar_container", "s_UIP_blockbar_container", "o_guiContainer", persistent: true, awake: false);
			CreateGameObject("o_UIP_shieldbar_container", "s_UIP_shieldbar_container", "o_guiContainer", persistent: true, awake: false);
			CreateGameObject("o_UIP_bookbar_container", "s_UIP_bookbar_container", "o_guiContainer", persistent: true, awake: false);
			CreateGameObject("o_UIP_blockbar_mask", "s_UIP_blockbar_mask", "o_gui_barHover", persistent: true).CollisionShape = (CollisionShapeFlags)1;
			CreateGameObject("o_UIP_shieldbar_mask", "s_UIP_shieldbar_mask", "o_gui_barHover", persistent: true);
			CreateGameObject("o_UIP_hoverCharBlock", "s_point", "o_hoverRenderContent").CollisionShape = (CollisionShapeFlags)1;
			CreateGameObject("o_UIP_firebar_mask", "s_UIP_firebar_mask", "o_gui_barHover", persistent: true).CollisionShape = (CollisionShapeFlags)1;
			CreateGameObject("o_UIP_bookbar_mask", "s_UIP_bookbar_mask", "o_gui_barHover", persistent: true);
			CreateGameObject("o_UIP_hoverCharFire", "s_point", "o_hoverRenderContent").CollisionShape = (CollisionShapeFlags)1;
			CreateGameObject("o_UIP_skill_second_panel", "s_UIP_skill_second_panel", "o_guiSimple", persistent: true, awake: false);
			CreateGameObject("o_UIP_skill_second_panel_P", "s_UIP_skill_second_panel_P", "o_guiSimple", persistent: true, awake: false);
			CreateGameObject("o_UIP_debuff_indicator");
			CreateGameObject("o_UIP_debuff_bleed_indicator", "s_UIP_debuff_bleed_indicator", "o_UIP_debuff_indicator");
			CreateGameObject("o_UIP_debuff_immobilize_indicator", "s_UIP_debuff_immobilize_indicator", "o_UIP_debuff_indicator");
			CreateGameObject("o_UIP_debuff_stagger_indicator", "s_UIP_debuff_stagger_indicator", "o_UIP_debuff_indicator");
			CreateGameObject("o_UIP_clock_outer", "s_UIP_clock_outer", "o_guiContainer", persistent: true, awake: false);
			CreateGameObject("o_gui_UIP_getsome", "s_gui_UIP_takesome", "o_button_actionkey");
			CreateGameObject("o_UIP_hunger", "s_db_hunger_1", "o_modificators");
			CreateGameObject("o_UIP_thirst", "s_db_thirsty", "o_modificators");
			CreateGameObject("o_gui_UIP_button_crafting", "s_gui_UIP_button_crafting", "o_bottompanel_button");
			CreateGameObject("o_UIP_button_crafting_container", "s_UIP_button_crafting_container", "o_guiSimple", persistent: true, awake: false);
			ScriptSet[] array = new ScriptSet[89]
			{
				new ScriptSet("o_settings_UIP", "gml_Object_o_settings_UIP_Create_0.gml", (EventType)0),
				new ScriptSet("o_settings_UIP", "gml_Object_o_settings_UIP_Other_10.gml", (EventType)7, 10u),
				new ScriptSet("o_settings_UIP", "gml_Object_o_settings_UIP_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_settings_UIP", "gml_Object_o_settings_UIP_Other_12.gml", (EventType)7, 12u),
				new ScriptSet("o_settings_UIP", "gml_Object_o_settings_UIP_Other_13.gml", (EventType)7, 13u),
				new ScriptSet("o_checkbox_UIP_ammocount", "gml_Object_o_checkbox_UIP_ammocount_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_ammocount", "gml_Object_o_checkbox_UIP_ammocount_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_hitcount", "gml_Object_o_checkbox_UIP_hitcount_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_hitcount", "gml_Object_o_checkbox_UIP_hitcount_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_getsome", "gml_Object_o_checkbox_UIP_getsome_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_getsome", "gml_Object_o_checkbox_UIP_getsome_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_triggertime", "gml_Object_o_checkbox_UIP_triggertime_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_triggertime", "gml_Object_o_checkbox_UIP_triggertime_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_indi_stagg", "gml_Object_o_checkbox_UIP_indi_stagg_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_indi_stagg", "gml_Object_o_checkbox_UIP_indi_stagg_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_indi_immob", "gml_Object_o_checkbox_UIP_indi_immob_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_indi_immob", "gml_Object_o_checkbox_UIP_indi_immob_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_indi_bleed", "gml_Object_o_checkbox_UIP_indi_bleed_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_indi_bleed", "gml_Object_o_checkbox_UIP_indi_bleed_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_gear_comp", "gml_Object_o_checkbox_UIP_gear_comp_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_gear_comp", "gml_Object_o_checkbox_UIP_gear_comp_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_clock", "gml_Object_o_checkbox_UIP_clock_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_clock", "gml_Object_o_checkbox_UIP_clock_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_hunger", "gml_Object_o_checkbox_UIP_hunger_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_hunger", "gml_Object_o_checkbox_UIP_hunger_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_thirst", "gml_Object_o_checkbox_UIP_thirst_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_thirst", "gml_Object_o_checkbox_UIP_thirst_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_craftingbutton", "gml_Object_o_checkbox_UIP_craftingbutton_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_craftingbutton", "gml_Object_o_checkbox_UIP_craftingbutton_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_checkbox_UIP_ruler", "gml_Object_o_checkbox_UIP_ruler_Create_0.gml", (EventType)0),
				new ScriptSet("o_checkbox_UIP_ruler", "gml_Object_o_checkbox_UIP_ruler_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_combobox_UIP_colorbar", "gml_Object_o_combobox_UIP_colorbar_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_combobox_UIP_colorbar", "gml_Object_o_combobox_UIP_colorbar_Other_24.gml", (EventType)7, 24u),
				new ScriptSet("o_combobox_UIP_second_skill_bar", "gml_Object_o_combobox_UIP_second_skill_bar_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_combobox_UIP_second_skill_bar", "gml_Object_o_combobox_UIP_second_skill_bar_Other_24.gml", (EventType)7, 24u),
				new ScriptSet("o_combobox_UIP_shieldbar", "gml_Object_o_combobox_UIP_shieldbar_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_combobox_UIP_shieldbar", "gml_Object_o_combobox_UIP_shieldbar_Other_24.gml", (EventType)7, 24u),
				new ScriptSet("o_combobox_UIP_bookbar", "gml_Object_o_combobox_UIP_bookbar_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_combobox_UIP_bookbar", "gml_Object_o_combobox_UIP_bookbar_Other_24.gml", (EventType)7, 24u),
				new ScriptSet("o_UIP_slider", "gml_Object_o_UIP_slider_Other_11.gml", (EventType)7, 11u),
				new ScriptSet("o_UIP_speedslider_gain", "gml_Object_o_UIP_speedslider_gain_Other_10.gml", (EventType)7, 10u),
				new ScriptSet("o_UIP_speedslider_other", "gml_Object_o_UIP_speedslider_other_Other_10.gml", (EventType)7, 10u),
				new ScriptSet("o_UIP_bothbar_container", "gml_Object_o_UIP_bothbar_container_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_bothbar_container", "gml_Object_o_UIP_bothbar_container_Draw_0.gml", (EventType)8),
				new ScriptSet("o_UIP_blockbar_container", "gml_Object_o_UIP_blockbar_container_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_blockbar_container", "gml_Object_o_UIP_blockbar_container_Draw_0.gml", (EventType)8),
				new ScriptSet("o_UIP_shieldbar_container", "gml_Object_o_UIP_shieldbar_container_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_shieldbar_container", "gml_Object_o_UIP_shieldbar_container_Draw_0.gml", (EventType)8),
				new ScriptSet("o_UIP_bookbar_container", "gml_Object_o_UIP_bookbar_container_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_bookbar_container", "gml_Object_o_UIP_bookbar_container_Draw_0.gml", (EventType)8),
				new ScriptSet("o_UIP_blockbar_mask", "gml_Object_o_UIP_blockbar_mask_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_shieldbar_mask", "gml_Object_o_UIP_shieldbar_mask_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_firebar_mask", "gml_Object_o_UIP_firebar_mask_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_bookbar_mask", "gml_Object_o_UIP_bookbar_mask_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_hoverCharBlock", "gml_Object_o_UIP_hoverCharBlock_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_hoverCharBlock", "gml_Object_o_UIP_hoverCharBlock_Other_20.gml", (EventType)7, 20u),
				new ScriptSet("o_UIP_hoverCharBlock", "gml_Object_o_UIP_hoverCharBlock_Other_21.gml", (EventType)7, 21u),
				new ScriptSet("o_UIP_hoverCharBlock", "gml_Object_o_UIP_hoverCharBlock_CleanUp_0.gml", (EventType)12),
				new ScriptSet("o_UIP_hoverCharFire", "gml_Object_o_UIP_hoverCharFire_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_hoverCharFire", "gml_Object_o_UIP_hoverCharFire_Other_20.gml", (EventType)7, 20u),
				new ScriptSet("o_UIP_hoverCharFire", "gml_Object_o_UIP_hoverCharFire_Other_21.gml", (EventType)7, 21u),
				new ScriptSet("o_UIP_hoverCharFire", "gml_Object_o_UIP_hoverCharFire_CleanUp_0.gml", (EventType)12),
				new ScriptSet("o_UIP_skill_second_panel", "gml_Object_o_UIP_skill_second_panel_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_skill_second_panel_P", "gml_Object_o_UIP_skill_second_panel_P_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_debuff_indicator", "gml_Object_o_UIP_debuff_indicator_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_debuff_indicator", "gml_Object_o_UIP_debuff_indicator_Destroy_0.gml", (EventType)1),
				new ScriptSet("o_UIP_debuff_indicator", "gml_Object_o_UIP_debuff_indicator_Step_0.gml", (EventType)3),
				new ScriptSet("o_UIP_debuff_bleed_indicator", "gml_Object_o_UIP_debuff_bleed_indicator_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_debuff_bleed_indicator", "gml_Object_o_UIP_debuff_bleed_indicator_Step_0.gml", (EventType)3),
				new ScriptSet("o_UIP_debuff_immobilize_indicator", "gml_Object_o_UIP_debuff_immobilize_indicator_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_debuff_immobilize_indicator", "gml_Object_o_UIP_debuff_immobilize_indicator_Step_0.gml", (EventType)3),
				new ScriptSet("o_UIP_debuff_stagger_indicator", "gml_Object_o_UIP_debuff_stagger_indicator_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_debuff_stagger_indicator", "gml_Object_o_UIP_debuff_stagger_indicator_Step_0.gml", (EventType)3),
				new ScriptSet("o_UIP_clock_outer", "gml_Object_o_UIP_clock_outer_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_clock_outer", "gml_Object_o_UIP_clock_outer_Draw_0.gml", (EventType)8),
				new ScriptSet("o_gui_UIP_getsome", "gml_Object_o_gui_UIP_getsome_Create_0.gml", (EventType)0),
				new ScriptSet("o_gui_UIP_getsome", "gml_Object_o_gui_UIP_getsome_Alarm_2.gml", (EventType)2, 2u),
				new ScriptSet("o_gui_UIP_getsome", "gml_Object_o_gui_UIP_getsome_Step_2.gml", (EventType)3, 2u),
				new ScriptSet("o_gui_UIP_getsome", "gml_Object_o_gui_UIP_getsome_Other_10.gml", (EventType)7, 10u),
				new ScriptSet("o_UIP_hunger", "gml_Object_o_UIP_hunger_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_hunger", "gml_Object_o_UIP_hunger_Alarm_2.gml", (EventType)2, 2u),
				new ScriptSet("o_UIP_hunger", "gml_Object_o_UIP_hunger_Other_10.gml", (EventType)7, 10u),
				new ScriptSet("o_UIP_thirst", "gml_Object_o_UIP_thirst_Create_0.gml", (EventType)0),
				new ScriptSet("o_UIP_thirst", "gml_Object_o_UIP_thirst_Alarm_2.gml", (EventType)2, 2u),
				new ScriptSet("o_UIP_thirst", "gml_Object_o_UIP_thirst_Other_10.gml", (EventType)7, 10u),
				new ScriptSet("o_gui_UIP_button_crafting", "gml_Object_o_gui_UIP_button_crafting_Create_0.gml", (EventType)0),
				new ScriptSet("o_gui_UIP_button_crafting", "gml_Object_o_gui_UIP_button_crafting_Step_2.gml", (EventType)3, 2u),
				new ScriptSet("o_gui_UIP_button_crafting", "gml_Object_o_gui_UIP_button_crafting_Other_10.gml", (EventType)7, 10u),
				new ScriptSet("o_UIP_button_crafting_container", "gml_Object_o_UIP_button_crafting_container_Create_0.gml", (EventType)0)
			};
			foreach (ScriptSet scriptSet in array)
			{
				Msl.AddNewEvent(scriptSet.Name, base.ModFiles.GetCode(scriptSet.File), scriptSet.Type, scriptSet.Subtype);
			}
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_settings_menu_Create_0"), "_tabButtonsArray"), "array_push(_tabButtonsArray, o_settings_UIP)"));
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_GlobalScript_scr_settingsInit"), "_settingsTabsArray"), "array_push(_settingsTabsArray, o_settings_UIP)"));
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_GlobalScript_scr_draw_text_doublecolor"), "        _returnSize = argument[10]"), "\r\n    if (argument_count >= 12)\r\n        var _colorThird = argument[11]\r\n    if (argument_count >= 13)\r\n        var _textThird = string(argument[12])"));
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_GlobalScript_scr_draw_text_doublecolor"), "    var _textWidth = _textFirstWidth + _textSecondWidth"), "\r\n    if (argument_count >= 13)\r\n    {\r\n        _textFull = (_textFull + _textThird)\r\n        var _textThirdWidth = (string_width(_textThird) * _scale)\r\n        _textWidth = (_textWidth + _textThirdWidth)\r\n    }"));
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_GlobalScript_scr_draw_text_doublecolor"), "    draw_text_transformed((_x + _offsetX + _textFirstWidth), (_y + _offsetY), _textSecond, _scale, _scale, 0)"), "\r\n    if (argument_count >= 13)\r\n    {\r\n        draw_set_color(_colorThird)\r\n        draw_text_transformed(((_x + _offsetX) + (_textFirstWidth + _textSecondWidth)), (_y + _offsetY), _textThird, _scale, _scale, 0)\r\n    }"));
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_bottompanel_Create_0"), "    scr_guiCreateInteractive(id, o_gui_button_map, (depth - 1), 0, 0)"), base.ModFiles, "gml_Object_o_bottompanel_Create_0.gml"));
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_player_Create_0"), "sec_mp2 = MP"), "sec_backfire = Backfire_Damage\nsec_backfire2 = Backfire_Damage\nsec_block = Block_Power\nsec_block2 = Block_Power"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchAll(Msl.LoadGML("gml_GlobalScript_scr_hoversDrawWeaponAttributes")), base.ModFiles, "gml_GlobalScript_scr_hoversDrawWeaponAttributes.gml"));
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_hoverWeapon_Create_0"), "priceHeight = 0"), "comped = -4\ncomp = -4\nattributesArrayCOMP = []\ncompingTo = -4\nsentData = -4\nparent = -4\n"));
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_hoverWeapon_Other_20"), "    other.attributesArray = scr_hoversGetAttributes(data, global.attribute_order_all_without_damage, [other.cursedAttributesArray, other.enchantedAttributesArray])"), base.ModFiles, "gml_Object_o_hoverWeapon_Other_20.gml"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_hoverWeapon_Other_21"), "        scr_hoversDrawWeaponAttributes(other.contentX, (other.contentY + _offsetY), other.contentWidth, other.fontDmgHeight, other.spaceHeight, other.attributesArray, other.textScale)"), base.ModFiles, "gml_Object_o_hoverWeapon_Other_21.gml"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_inv_slot_Other_13"), "                    hoverComparisonID = scr_hoverCreate(hoverID, _comparisonID, o_hoverWeapon, _hoverComparisonPlacementsArray, _hoverComparisonDepthOffset)"), "                    hoverComparisonID = scr_hoverCreate(hoverID, _comparisonID, o_hoverWeapon, _hoverComparisonPlacementsArray, _hoverComparisonDepthOffset, 1)\r\n                    var _hoverID = hoverID\r\n                    with (hoverComparisonID)\r\n                    {\r\n                        with (contentRender)\r\n                            comped = _hoverID.contentRender\r\n                    }"));
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_GlobalScript_scr_hoverCreate"), "                scr_guiVisibleUpdate(id, false)"), "                if (argument_count >= 6)\n                    compingTo = argument0.contentRender\n                parent = _hover"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchAll(Msl.LoadGML("gml_GlobalScript_scr_skill_change")), base.ModFiles, "gml_GlobalScript_scr_skill_change.gml"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchAll(Msl.LoadGML("gml_GlobalScript_scr_skill_swap")), base.ModFiles, "gml_GlobalScript_scr_skill_swap.gml"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_abilities_Step_1"), "if (keyboard_check_pressed(ord(button)) && (!(position_meeting(global.guiMouseX, global.guiMouseY, o_skill_ico))) && global.skill_can_cast)"), "            var but = ord(button)\n            var second_panel = 0\n            if (but < ord(\"0\") || but > ord(\"9\"))\n            {\n                second_panel = 1\n                but = (button == \"!\" ? 49 : but)\n                but = (button == \"@\" ? 50 : but)\n                but = (button == \"#\" ? 51 : but)\n                but = (button == \"$\" ? 52 : but)\n                but = (button == \"%\" ? 53 : but)\n                but = (button == \"^\" ? 54 : but)\n                but = (button == \"&\" ? 55 : but)\n                but = (button == \"*\" ? 56 : but)\n                but = (button == \"(\" ? 57 : but)\n                but = (button == \")\" ? 48 : but)\n            }\n            if (keyboard_check_pressed(but) && (!(position_meeting(global.guiMouseX, global.guiMouseY, o_skill_ico))) && global.skill_can_cast && ((!second_panel) ^ keyboard_check(vk_shift)))"));
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_abilities_Other_24"), "    case 22:"), "        var real_num = number"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_abilities_Other_24"), "                            ds_list_replace(list, number, -4)"), "                            if (real_num >= 10)\n                            {\n                                if (o_skill_fast_panel.set_number >= (o_skill_fast_panel.max_number - 1))\n                                    list = ds_list_find_value(o_skill_fast_panel.skills, 0)\n                                else\n                                    list = ds_list_find_value(o_skill_fast_panel.skills, (o_skill_fast_panel.set_number + 1))\n                                real_num -= 10\n                            }\n                            ds_list_replace(list, real_num, -4)"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_abilities_Other_24"), "                        ds_list_replace(list, number, -4)"), "                        if (real_num >= 10)\n                        {\n                            if (o_skill_fast_panel.set_number >= (o_skill_fast_panel.max_number - 1))\n                                list = ds_list_find_value(o_skill_fast_panel.skills, 0)\n                            else\n                                list = ds_list_find_value(o_skill_fast_panel.skills, (o_skill_fast_panel.set_number + 1))\n                            real_num -= 10\n                        }\n                        ds_list_replace(list, real_num, -4)"));
			Msl.Save(Msl.InsertBelow(Msl.MatchBelow(Msl.LoadGML("gml_Object_o_skill_fast_panel_Create_0"), "    ds_list_add(slot, _slot)", 1), base.ModFiles, "gml_Object_o_skill_fast_panel_Create_0.gml"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchAll(Msl.LoadGML("gml_Object_o_skill_fast_panel_Other_10")), base.ModFiles, "gml_Object_o_skill_fast_panel_Other_10.gml"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchFrom(Msl.LoadGML("gml_GlobalScript_scr_create_skill"), "        var _list = ds_list_find_value(skills, set_number)"), "    {\r\n        var _list = ds_list_find_value(skills, set_number)\r\n        var _list_real = ds_list_find_value(skills, set_number)\r\n        if (set_number >= (max_number - 1))\r\n            _list_real = ds_list_find_value(skills, 0)\r\n        else\r\n            _list_real = ds_list_find_value(skills, (set_number + 1))\r\n    }"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchFrom(Msl.LoadGML("gml_GlobalScript_scr_create_skill"), "        ds_list_replace(_list, number, object_index)"), "        if (number >= 10)\n            ds_list_replace(_list_real, (number - 10), object_index)\n        else\n            ds_list_replace(_list, number, object_index)"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchAll(Msl.LoadGML("gml_GlobalScript_scr_skill_fast_swap")), base.ModFiles, "gml_GlobalScript_scr_skill_fast_swap.gml"));
			Msl.Save(Msl.InsertAbove(Msl.MatchFrom(Msl.LoadGML("gml_Object_o_container_parent_Other_24"), "with (getbutton)"), base.ModFiles, "gml_Object_o_container_parent_Other_24.gml"));
			Msl.Save(Msl.InsertAbove(Msl.MatchFrom(Msl.LoadGML("gml_GlobalScript_scr_adaptiveTakeAllButtonCreate"), "    var _spriteIndex = s_gui_takeall"), base.ModFiles, "gml_GlobalScript_scr_adaptiveTakeAllButtonCreate.gml"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_player_Create_0")), "if (!variable_global_exists(\"speedisother\"))\n    global.speedisother = 0\ngame_set_speed(((global.speedisother == 1 && global.speedToggle == 1) ? (global.speedother * 40) : (global.speedslider * 40)), gamespeed_fps)\nif (global.speedToggle == 0)\n    global.speedisother = 0"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_player_KeyPress_115")), "if (global.speedToggle == 1)\n{\n    global.speedisother = (!global.speedisother)\n    scr_actionsLogUpdate((\"Game speed: \" + string((global.speedisother == 0 ? global.speedslider : global.speedother))))\n}\ngame_set_speed(((global.speedisother == 1 && global.speedToggle == 1) ? (global.speedother * 40) : (global.speedslider * 40)), gamespeed_fps)\nif (global.speedToggle == 0)\n    global.speedisother = 0"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_settings_apply_Other_10")), "if (!variable_global_exists(\"speedisother\"))\n    global.speedisother = 0\nif (global.speedToggle == 1)\n{\n    scr_actionsLogUpdate((\"Game speed: \" + string((global.speedisother == 0 ? global.speedslider : global.speedother))))\n}\ngame_set_speed(((global.speedisother == 1 && global.speedToggle == 1) ? (global.speedother * 40) : (global.speedslider * 40)), gamespeed_fps)\nif (global.speedToggle == 0)\n    global.speedisother = 0"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_settings_accept_Other_10")), "if (!variable_global_exists(\"speedisother\"))\n    global.speedisother = 0\nif (global.speedToggle == 1)\n{\n    scr_actionsLogUpdate((\"Game speed: \" + string((global.speedisother == 0 ? global.speedslider : global.speedother))))\n}\ngame_set_speed(((global.speedisother == 1 && global.speedToggle == 1) ? (global.speedother * 40) : (global.speedslider * 40)), gamespeed_fps)\nif (global.speedToggle == 0)\n    global.speedisother = 0"));
			Msl.Save(Msl.InsertAbove(Msl.MatchAll(Msl.LoadGML("gml_Object_o_enemy_Other_10")), base.ModFiles, "gml_GlobalScript_scr_enemy_choose_state.gml"));
			Msl.Save(Msl.InsertBelow(Msl.MatchBelow(Msl.LoadGML("gml_GlobalScript_scr_hunger_change"), "scr_atr_set", 1), "    if (!(((instance_exists(o_UIP_hunger) || instance_exists(o_db_hunger)) || global.hungerbuff == 0)) && scr_atr(\"Hunger\") >= 1)\r\n    {\r\n        var _hunger_indicator = instance_create_depth(-5000, -5000, 0, o_UIP_hunger)\r\n        _hunger_indicator.target = o_player\r\n        _hunger_indicator.owner = o_player\r\n        _hunger_indicator.duration = round(scr_atr(\"Hunger\")) + 1\r\n        _hunger_indicator.have_duration = false\r\n        _hunger_indicator.guiVisibility = false\r\n        _hunger_indicator.persistent = false\r\n        with (o_player)\r\n            ds_list_add(buffs, _hunger_indicator)\r\n    }"));
			Msl.Save(Msl.InsertBelow(Msl.MatchBelow(Msl.LoadGML("gml_GlobalScript_scr_thirsty_change"), "scr_atr_set", 1), "    if (!(((instance_exists(o_UIP_thirst) || instance_exists(o_db_thirst)) || global.thirstbuff == 0)) && scr_atr(\"Thirsty\") >= 1)\r\n    {\r\n        var _thirst_indicator = instance_create_depth(-5000, -5000, 0, o_UIP_thirst)\r\n        _thirst_indicator.target = o_player\r\n        _thirst_indicator.owner = o_player\r\n        _thirst_indicator.duration = round(scr_atr(\"Thirsty\")) + 1\r\n        _thirst_indicator.have_duration = false\r\n        _thirst_indicator.guiVisibility = false\r\n        _thirst_indicator.persistent = false\r\n        with (o_player)\r\n            ds_list_add(buffs, _thirst_indicator)\r\n    }"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchFrom(Msl.LoadGML("gml_GlobalScript_scr_player_path_draw"), "draw_sprite_ext(s_waypoint, 0, _xx, _yy, _scale, _scale, 0, c_white, argument2)"), "            if (global.ruler == 1)\r\n                scr_drawText(_xx, _yy, string(i), c_gray, fa_center, fa_middle, global.f_digits)\r\n            else\r\n                draw_sprite_ext(s_waypoint, 0, _xx, _yy, _scale, _scale, 0, c_white, argument2)"));
			Msl.Save(Msl.InsertBelow(Msl.MatchFrom(Msl.LoadGML("gml_GlobalScript_scr_cursorInteractionSpriteUpdate"), "                    cursorFeatherButtonVisible = _ammo_button_visible"), "                    if (global.ammocount == 1 && _ammo_button_visible)\r\n                        ammo_stack = ds_list_find_value(_item, 6)"));
			Msl.Save(Msl.ReplaceBy(Msl.MatchFrom(Msl.LoadGML("gml_GlobalScript_scr_cursorFeather"), "        scr_drawText((_guiX + 25 * _scale), (_guiY + 20 * _scale), _currentButton, c_white, fa_left, fa_top, global.f_dmg, (0.5 * _scale))"), "        if (global.ammocount == 1)\r\n            scr_drawText((_guiX + 25 * _scale), (_guiY + 20 * _scale), (_currentButton + \" # \" + string(o_floor_target.ammo_stack)), c_white, fa_left, fa_top, global.f_dmg, (0.5 * _scale))\r\n        else\r\n            scr_drawText((_guiX + 25 * _scale), (_guiY + 20 * _scale), _currentButton, c_white, fa_left, fa_top, global.f_dmg, (0.5 * _scale))"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_b_steel_feast_Create_0")), "image_speed = 0\r\nif (global.hitcount == 1)\r\n    image_index = attack_count + 1\r\nelse\r\n    image_index = 0"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_b_steel_feast_Other_20")), "if (global.hitcount == 1)\r\n    image_index = attack_count + 1\r\nelse\r\n    image_index = 0"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_b_carnage_Create_0")), "image_speed = 0\r\nif (global.hitcount == 1)\r\n    image_index = attack_count + 1\r\nelse\r\n    image_index = 0"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_b_carnage_Other_20")), "if (global.hitcount == 1)\r\n    image_index = attack_count + 1\r\nelse\r\n    image_index = 0"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_b_unwavering_stance_Create_0")), "image_speed = 0\r\nif (global.hitcount == 1)\r\n    image_index = attack_count + 1\r\nelse\r\n    image_index = 0"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_b_unwavering_stance_Other_20")), "if (global.hitcount == 1)\r\n    image_index = attack_count + 1\r\nelse\r\n    image_index = 0"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_b_rampage_Create_0")), "image_speed = 0\r\nif (global.hitcount == 1)\r\n    image_index = attack_count + 1\r\nelse\r\n    image_index = 0"));
			Msl.Save(Msl.InsertBelow(Msl.MatchAll(Msl.LoadGML("gml_Object_o_b_rampage_Other_20")), "if (global.hitcount == 1)\r\n    image_index = attack_count + 1\r\nelse\r\n    image_index = 0"));
			((Mod)this).PatchMod();
			UndertaleSprite sprite = Msl.GetSprite("s_gui_UIP_takesome");
			sprite.BBoxMode = 2u;
			sprite.OriginX = 2;
			sprite.OriginY = 2;
			UndertaleSprite sprite2 = Msl.GetSprite("s_gui_UIP_takesome_small");
			sprite2.OriginX = 1;
			sprite2.OriginY = 2;
			Msl.GetSprite("s_UIP_debuff_bleed_indicator").OriginX = 4;
			Msl.GetSprite("s_UIP_debuff_immobilize_indicator").OriginX = 4;
			Msl.GetSprite("s_UIP_debuff_stagger_indicator").OriginX = 4;
			UndertaleSprite sprite3 = Msl.GetSprite("s_gui_UIP_button_crafting");
			sprite3.OriginX = 9;
			sprite3.OriginY = 15;
		}

		public UndertaleGameObject CreateGameObject(string objName, string sprName = "", string perName = "", bool persistent = false, bool awake = true)
		{
			UndertaleGameObject val = Msl.AddObject(objName);
			if (sprName != "")
			{
				val.Sprite = Msl.GetSprite(sprName);
			}
			val.Visible = true;
			if (perName != "")
			{
				val.ParentId = Msl.GetObject(perName);
			}
			val.Persistent = persistent;
			val.Awake = awake;
			return val;
		}
	}
}
