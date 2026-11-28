event_inherited();
var _uiparr0 = ["", "Вторая панель действий", "Second action bar", "第二行动栏", "Zweite Aktionsleiste", "Segunda barra de acciones", "Deuxième barre d'action", "Seconda barra azioni", "Segunda barra de ações", "Drugi pasek akcji", "İkinci eylem çubuğu", "第2アクションバー", "두 번째 액션 바"];
var _uiparr1 = ["", "Панель блока", "Block bar", "格挡栏", "Blockleiste", "Barra de bloqueo", "Barre de blocage", "Barra di blocco", "Barra de bloqueio", "Pasek bloku", "Blok çubuğu", "ブロックバー", "막기 바"];
var _uiparr2 = ["", "Панель отдачи", "Backfire bar", "反噬栏", "Rückschlagleiste", "Barra de contragolpe", "Barre de contrecoup", "Barra di contraccolpo", "Barra de recuo", "Pasek odrzutu", "Geri tepme çubuğu", "バックファイアバー", "역류 바"];
var _uiparr3 = ["", "Цвета панелей", "Bars' colors", "栏颜色", "Leistenfarben", "Colores de barras", "Couleurs des barres", "Colori delle barre", "Cores das barras", "Kolory pasków", "Çubuk renkleri", "バーの色", "바 색상"];
var _uiparr4 = ["", "Изменение расположения нижней панели и второй панели действий\nВозможно только из главного меню", "Changing the layout of the bottom panel and the second action bar\nCan only be done from the main menu", "更改底部面板和第二行动栏的布局\n只能在主菜单中进行", "Das Layout der unteren Leiste und der zweiten Aktionsleiste\nkann nur im Hauptmenü geändert werden", "Cambiar la disposición del panel inferior y la segunda barra de acciones\nsolo es posible desde el menú principal", "La disposition du panneau inférieur et de la deuxième barre d'action\nne peut être modifiée que depuis le menu principal", "Modificare il layout del pannello inferiore e della seconda barra azioni\nè possibile solo dal menu principale", "Alterar o layout do painel inferior e da segunda barra de ações\nsó pode ser feito no menu principal", "Zmiana układu dolnego panelu i drugiego paska akcji\njest możliwa tylko z menu głównego", "Alt panelin ve ikinci eylem çubuğunun düzenini değiştirmek\nyalnızca ana menüden yapılabilir", "下部パネルと第2アクションバーのレイアウト変更は\nメインメニューからのみ可能です", "하단 패널과 두 번째 액션 바의 레이아웃 변경은\n메인 메뉴에서만 가능합니다"];
var _uiparr5 = ["", "Скорость игры (нестабильно)", "Game speed (unstable)", "游戏速度（不稳定）", "Spieltempo (instabil)", "Velocidad del juego (inestable)", "Vitesse du jeu (instable)", "Velocità di gioco (instabile)", "Velocidade do jogo (instável)", "Prędkość gry (niestabilne)", "Oyun hızı (kararsız)", "ゲーム速度（不安定）", "게임 속도 (불안정)"];
var _uiparr6 = ["", "Скорость при переключении", "Toggle to game speed", "切换游戏速度", "Umschalt-Tempo", "Velocidad al alternar", "Vitesse de bascule", "Velocità alternata", "Velocidade ao alternar", "Prędkość przełączania", "Geçiş hızı", "切替時の速度", "전환 시 게임 속도"];

with (guiParent)
{
    scr_guiContainerSpaceUpdate(rightContainer, 10, 10, 10, 10);
    scr_guiContainerChildrenSpaceUpdate(rightContainer, 0, 5);
    
    if (room == global.mainMenuRoom)
    {
        scr_guiCreateCombobox(rightContainer, 9707, depth - 1, 0, 0, _uiparr0[clamp(global.language, 1, 12)]);
        scr_guiCreateCombobox(rightContainer, 9708, depth - 1, 0, 0, _uiparr1[clamp(global.language, 1, 12)]);
        scr_guiCreateCombobox(rightContainer, 9709, depth - 1, 0, 0, _uiparr2[clamp(global.language, 1, 12)]);
        scr_guiCreateCombobox(rightContainer, 9706, depth - 1, 0, 0, _uiparr3[clamp(global.language, 1, 12)]);
        scr_guiCreateCheckbox(rightContainer, 9701, depth - 1, 0, 0);
        scr_guiCreateCheckbox(rightContainer, 9704, depth - 1, 0, 0);
    }
    else
    {
        scr_guiCreateText(rightContainer, depth - 1, 0, 0, _uiparr4[clamp(global.language, 1, 12)], make_colour_rgb(149, 121, 106));
    }
    
    scr_guiCreateCheckbox(rightContainer, 9702, depth - 1, 0, 0);
    scr_guiCreateCheckbox(rightContainer, 9703, depth - 1, 0, 0);
    scr_guiCreateCheckbox(rightContainer, 9699, depth - 1, 0, 0);
    scr_guiCreateCheckbox(rightContainer, 9697, depth - 1, 0, 0);
    scr_guiCreateCheckbox(rightContainer, 9698, depth - 1, 0, 0);
    scr_guiCreateCheckbox(rightContainer, 9700, depth - 1, 0, 0);
    scr_guiCreateCheckbox(rightContainer, 9695, depth - 1, 0, 0);
    scr_guiCreateCheckbox(rightContainer, 9705, depth - 1, 0, 0);
    scr_guiCreateCheckbox(rightContainer, 9693, depth - 1, 0, 0);
    scr_guiCreateCheckbox(rightContainer, 9694, depth - 1, 0, 0);
    scr_guiCreateCheckbox(rightContainer, 9696, depth - 1, 0, 0);
    var _container = scr_guiCreateContainer(rightContainer, 85, depth);
    scr_guiSizeUpdate(_container, rightContainerWidth, 14);
    scr_guiCreateText(_container, depth - 1, 0, 2, _uiparr5[clamp(global.language, 1, 12)], make_colour_rgb(149, 121, 106));
    
    with (scr_guiCreateContainer(_container, 6778, depth - 1, 118, 2))
    {
        slider = scr_guiCreateInteractive(id, 9711, depth - 1);
        
        with (slider)
        {
            valueMin = 0.1;
            valueMax = 5;
            positionPercent = (global.speedslider - 0.1) / 4.9;
            event_user(1);
        }
        
        valueLeft = math_round(slider.value * 10) / 10;
        valueRight = 5;
        slider.valueRight = 5;
    }
    
    _container = scr_guiCreateContainer(rightContainer, 85, depth);
    scr_guiSizeUpdate(_container, rightContainerWidth, 14);
    scr_guiCreateText(_container, depth - 1, 0, 2, _uiparr6[clamp(global.language, 1, 12)], make_colour_rgb(149, 121, 106));
    
    with (scr_guiCreateContainer(_container, 6778, depth - 1, 118, 2))
    {
        slider = scr_guiCreateInteractive(id, 9712, depth - 1);
        
        with (slider)
        {
            valueMin = 0.1;
            valueMax = 5;
            positionPercent = (global.speedother - 0.1) / 4.9;
            event_user(1);
        }
        
        valueLeft = math_round(slider.value * 10) / 10;
        valueRight = 5;
        slider.valueRight = 5;
    }
}
