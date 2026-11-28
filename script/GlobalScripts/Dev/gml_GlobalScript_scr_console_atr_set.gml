function scr_console_attr_help()
{
    return [["attr [id… amount] | [reset]", green], ["Изменяет атрибуты персонажа, такие как сила ловкость, шанс крита и тд...", gray], ["Опции:", white], ["id...: идентификатор атрибута который следует изменить.", gray], ["amount: Значение атрибута. (по умолчанию 0).", gray], ["reset: Сбрасывает все атрибуты персонажа до 0. ", gray], ["Список основных атрибутов:", white], ["'str' или 'strength': Сила", gray], ["'agl' или 'agility': Ловкость", gray], ["'prc' или 'perception': Восприятие", gray], ["'vit' или 'vitality': Живучесть", gray], ["'wil' или 'willpower': Воля", gray]];
}

function scr_console_atr_set()
{
}
