global.debug_forcerumor_mode = 0;
global.debug_forcerumor_kind = undefined;
global.debug_forcerumor_norange = false;

function scr_console_forcerumor_help()
{
    return [["forcerumor [mode]", green], ["Форсирует всем НПЦ слухи.", gray], ["Начнёт работать только на НПЦ из новой комнаты или после обновления слухов.", gray], ["* Режим \"none\" отключает этот дебаг", gray], ["Опции:", white], ["mode: Режим слухов (none/always/free/paid)", gray]];
}

function scr_console_forcerumor()
{
}
