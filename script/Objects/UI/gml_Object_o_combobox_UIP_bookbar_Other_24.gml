event_inherited();
var _uiparr0 = ["", "Панель", "Bar", "栏", "Leiste", "Barra", "Barre", "Barra", "Barra", "Pasek", "Çubuk", "バー", "바"];
var _uiparr1 = ["", "Книга", "Book", "书", "Buch", "Libro", "Livre", "Libro", "Livro", "Księga", "Kitap", "本", "책"];
var _uiparr2 = ["", "Убрана", "Removed", "移除", "Entfernt", "Eliminada", "Retirée", "Rimossa", "Removida", "Usunięty", "Kaldırıldı", "削除", "제거"];
ds_list_add(optionsNamesList, _uiparr0[clamp(global.language, 1, 12)], _uiparr1[clamp(global.language, 1, 12)], _uiparr2[clamp(global.language, 1, 12)]);
ds_list_add(optionsValuesList, 0, 1, 2);
optionIndex = ds_list_find_index(optionsValuesList, global.bookbar);

if (optionIndex == -1)
{
    optionIndex = 0;
    global.bookbar = ds_list_find_value(optionsValuesList, 0);
}
