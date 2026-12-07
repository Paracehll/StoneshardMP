global.turns--;
scr_atr_set("MP", MP);
scr_atr_set("HP", HP);
scr_atr_set("Block_RecoveryStatus", Block_RecoveryStatus);
scr_atr_set("Fire_Damage_Progress", Fire_Damage_Progress);
scr_atr_set("Shock_Damage_Progress", Shock_Damage_Progress);
scr_atr_set("Poison_Damage_Progress", Poison_Damage_Progress);
scr_atr_set("Frost_Damage_Progress", Frost_Damage_Progress);
scr_atr_set("Caustic_Damage_Progress", Caustic_Damage_Progress);
scr_atr_set("Arcane_Damage_Progress", Arcane_Damage_Progress);
scr_atr_set("Unholy_Damage_Progress", Unholy_Damage_Progress);
scr_atr_set("Sacred_Damage_Progress", Sacred_Damage_Progress);
scr_atr_set("Psionic_Damage_Progress", Psionic_Damage_Progress);

if (audio_is_playing(cough_snd))
    audio_stop_sound(cough_snd);
