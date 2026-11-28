scr_locationRoomPresetFlagsResetersExecute("default");
random_set_seed(scr_globaltile_seed_get("seed"));
event_user(0);
random_set_seed(scr_globaltile_seed_get("mobsSeed"));
event_user(1);
scr_locationRoomEntityInitDataReset();
randomize();
scr_locationRoomPresetLoaderCreate(scr_locationGenerateTag(), scr_locationRoomGenerateTag(), "default");
scr_locationRoomPresetSaverCreate(scr_locationGenerateTag(), scr_locationRoomGenerateTag(), "default");
