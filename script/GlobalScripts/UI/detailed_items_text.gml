function detailed_items_text(arg0)
{
    var _key = arg0;
    var _lang = 1;
    
    if (variable_global_exists("language"))
        _lang = clamp(global.language - 1, 0, 11);
    
    var _texts = [];
    
    if (_key == "caravan_header")
        _texts = ["Караван", "Caravan", "大篷车", "Karawane", "Caravana", "Caravane", "Carovana", "Caravana", "Karawana", "Kervan", "キャラバン", "여행대"];
    else if (_key == "quest_header")
        _texts = ["Задание", "Quest", "任务", "Quest", "Misión", "Quête", "Missione", "Missão", "Zadanie", "Görev", "クエスト", "퀘스트"];
    else if (_key == "required")
        _texts = ["Требуется", "Required", "需求", "Benötigt", "Requerido", "Requis", "Richiesto", "Necessário", "Wymagane", "Gereken", "必要数", "필요"];
    else if (_key == "bag")
        _texts = ["в сумке", "Bag", "背包", "Tasche", "Bolsa", "Sac", "Borsa", "Bolsa", "Torba", "Çanta", "所持", "소지"];
    else if (_key == "chest")
        _texts = ["в сундуке", "Chest", "箱子", "Truhe", "Cofre", "Coffre", "Baule", "Baú", "Skrzynia", "Sandık", "倉庫", "보관함"];
    else if (_key == "completed")
        _texts = ["Выполнено", "Completed", "已完成", "Abgeschlossen", "Completado", "Terminé", "Completato", "Concluído", "Ukończone", "Tamamlandı", "完了", "완료됨"];
    else if (_key == "not_started")
        _texts = ["Не начато", "Not Started", "未接取", "Nicht begonnen", "No iniciada", "Non commencée", "Non iniziata", "Não iniciada", "Nie rozpoczęto", "Başlamadı", "未受注", "미수락"];
    else if (_key == "in_progress")
        _texts = ["В процессе", "In Progress", "进行中", "Im Gange", "En curso", "En cours", "In corso", "Em andamento", "W toku", "Devam ediyor", "進行中", "진행 중"];
    else if (_key == "unlocked")
        _texts = ["Открыто", "Unlocked", "已解锁", "Freigeschaltet", "Desbloqueado", "Débloqué", "Sbloccato", "Desbloqueado", "Odblokowane", "Açıldı", "解放済み", "해금됨"];
    else if (_key == "npc_label")
        _texts = ["NPC", "NPC", "NPC", "NSC", "PNJ", "PNJ", "PNG", "NPC", "NPC", "GBK", "NPC", "NPC"];
    else if (_key == "potion_duration")
        _texts = ["Длительность", "Duration", "持续时间", "Dauer", "Duración", "Durée", "Durata", "Duração", "Czas trwania", "Süre", "効果時間", "지속 시간"];
    else if (_key == "turns")
        _texts = ["ходов", "turns", "回合", "Runden", "turnos", "tours", "turni", "turnos", "tur", "tur", "ターン", "턴"];
    else if (_key == "value_header")
        _texts = ["Реальная стоимость", "Real Value", "真实价值", "Wahrer Wert", "Valor real", "Valeur réelle", "Valore reale", "Valor real", "Rzeczywista wartość", "Gerçek Değer", "実際の価値", "실제 가치"];
    else if (_key == "max_sell")
        _texts = ["Макс. продажа", "Max Sell", "最高售价", "Max. Verkauf", "Venta máx.", "Vente max.", "Vendita max", "Venda máx.", "Maks. sprzedaż", "Maks. Satış", "最高売却額", "최대 판매가"];
    else if (_key == "per_slot")
        _texts = ["за кл.", "per slot", "每格", "pro Platz", "por casilla", "par case", "per casella", "por espaço", "za pole", "kare başına", "マス毎", "칸당"];
    else if (_key == "best_buyer")
        _texts = ["Лучший покупатель", "Best Buyer", "买家推荐", "Bester Käufer", "Mejor comprador", "Meilleur acheteur", "Miglior acquirente", "Melhor comprador", "Najlepszy kupiec", "En İyi Alıcı", "おすすめ買主", "추천 구매자"];
    else if (_key == "slots")
        _texts = ["кл.", "slots", "格", "Plätze", "casillas", "cases", "caselle", "espaços", "pól", "kare", "マス", "칸"];
    else if (_key == "menu_title")
        _texts = ["Подробное описание предметов", "Detailed Items", "更详细的物品", "Detaillierte Gegenstände", "Objetos detallados", "Objets détaillés", "Oggetti dettagliati", "Itens detalhados", "Szczegółowe przedmioty", "Ayrıntılı Eşyalar", "詳細アイテム", "상세 아이템"];
    else if (_key == "menu_value")
        _texts = ["Показывать реальную стоимость и выгоду", "Show Real Sell Value & Slot Efficiency", "显示物品真实价值与单格利润", "Wahren Wert & Platzeffizienz anzeigen", "Mostrar valor real y beneficio por casilla", "Afficher la valeur réelle et rentabilité", "Mostra valore reale ed efficienza", "Mostrar valor real e lucro por espaço", "Pokaż rzeczywistą wartość i zysk na pole", "Gerçek Değeri ve Kare Verimliliğini Göster", "実際の価値とスロット効率を表示", "실제 가치 및 칸당 효율 표시"];
    else if (_key == "menu_quest")
        _texts = ["Показывать задания и количество", "Show Quest Association & Counts", "显示主线/支线任务关联与数量", "Quests & Anzahlen anzeigen", "Mostrar misiones y cantidad", "Afficher les quêtes et quantités", "Mostra missioni e quantità", "Mostrar missões e contagens", "Pokaż zadania i ilość", "Görevleri ve Sayıları Göster", "クエスト関連と所持数を表示", "퀘스트 연관 및 수량 표시"];
    else if (_key == "menu_caravan")
        _texts = ["Показывать караван и количество", "Show Caravan Upgrade Association", "显示大篷车升级关联与数量", "Karawane & Anzahlen anzeigen", "Mostrar mejoras de caravana", "Afficher les améliorations de caravane", "Mostra potenziamenti carovana", "Mostrar melhorias da caravana", "Pokaż ulepszenia karawany", "Kervan Geliştirmelerini Göster", "キャラバン強化と所持数を表示", "여행대 업그레이드 및 수량 표시"];
    else if (_key == "menu_potion")
        _texts = ["Подробные эффекты зелий", "Show Detailed Potion Effects", "显示药水详尽数值与效果说明", "Detaillierte Trankeffekte", "Efectos detallados de pociones", "Effets détaillés des potions", "Effetti dettagliati delle pozioni", "Efeitos detalhados de poções", "Szczegółowe efekty mikstur", "Ayrıntılı İksir Etkileri", "ポーション詳細効果を表示", "물약 상세 수치 및 효과 표시"];
    else if (_key == "menu_freshness")
        _texts = ["Точный срок годности (дни и часы)", "Show Detailed Freshness (Days & Hours)", "显示食物精准保质期（天与小时）", "Genaue Haltbarkeit (Tage & Std.)", "Caducidad detallada (días y horas)", "Fraîcheur détaillée (jours et heures)", "Freschezza dettagliata (giorni e ore)", "Validade detalhada (dias e horas)", "Dokładna świeżość (dni i godz.)", "Ayrıntılı Tazelik (Gün ve Saat)", "食品の賞味期限詳細（日・時間）", "음식 정밀 유통기한 (일 및 시간)"];
    else if (_key == "day_short")
        _texts = ["д.", "d", "天", "T.", "d.", "j.", "g.", "d.", "d.", "g.", "日", "일"];
    else if (_key == "hour_short")
        _texts = ["ч.", "h", "小时", "Std.", "h.", "h.", "o.", "h.", "godz.", "sa.", "時間", "시간"];
    else
        return _key;
    
    return _texts[_lang];
}
