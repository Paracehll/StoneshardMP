function detailed_items_get_pt_effect_text(arg0, arg1)
{
    var _script = arg0;
    var _tier = arg1;
    var _lang = 1;
    
    if (variable_global_exists("language"))
        _lang = clamp(global.language - 1, 0, 11);
    
    switch (_script)
    {
        case "good_pt_healing":
            var _pct = "25%";
            
            if (_tier == 1)
                _pct = "66%";
            else if (_tier == 2)
                _pct = "50%";
            
            var _t = ["Восстановление HP: +" + _pct + " от макс. здоровья", "Health Restoration: +" + _pct + " Max HP", "生命恢复: +" + _pct + " 最大生命值", "Gesundheitsregeneration: +" + _pct + " Max. HP", "Recuperación de salud: +" + _pct + " Salud máx.", "Restauration de Santé: +" + _pct + " PV max", "Ripristino Salute: +" + _pct + " Salute max", "Recuperação de Vida: +" + _pct + " Vida máx.", "Odzyskiwanie życia: +" + _pct + " Maks. zdrowia", "Can Yenilenmesi: +" + _pct + " Maks. Can", "HP回復: 最大HPの+" + _pct + "", "체력 회복: 최대 체력의 +" + _pct + ""];
            return _t[_lang];
        
        case "good_pt_painkilling":
            var _val = "25";
            
            if (_tier == 1)
                _val = "75";
            else if (_tier == 2)
                _val = "50";
            
            _t = ["Боль: -" + _val + "%", "Pain: -" + _val + "%", "疼痛: -" + _val + "%", "Schmerz: -" + _val + "%", "Dolor: -" + _val + "%", "Douleur: -" + _val + "%", "Dolore: -" + _val + "%", "Dor: -" + _val + "%", "Ból: -" + _val + "%", "Ağrı: -" + _val + "%", "苦痛: -" + _val + "%", "고통: -" + _val + "%"];
            return _t[_lang];
        
        case "good_pt_anestetic":
            _t = ["Боль сбрасывается до 0; +100% Сопр. боли", "Resets Pain to 0; +100% Pain Resistance", "疼痛归零; 获得 +100% 疼痛抗性", "Setzt Schmerz auf 0 zurück; +100% Schmerzresistenz", "Reinicia el dolor a 0; +100% Resistencia al dolor", "Réinitialise la Douleur à 0; +100% Résistance à la Douleur", "Azzera il Dolore; +100% Resistenza al Dolore", "Zera a Dor; +100% Resistência à Dor", "Resetuje ból do 0; +100% Odporności na ból", "Ağrıyı 0'a sıfırlar; +%100 Ağrı Direnci", "苦痛を0にリセット; +100% 苦痛耐性", "고통을 0으로 초기화; +100% 고통 저항력"];
            return _t[_lang];
        
        case "good_pt_antivenom":
            var _intox = "50";
            
            if (_tier == 1)
                _intox = "100";
            else if (_tier == 2)
                _intox = "75";
            
            _t = ["Снимает отравление; Интоксикация: -" + _intox + "%", "Cures Poison; Intoxication: -" + _intox + "%", "解除中毒; 迷醉度: -" + _intox + "%", "Heilt Vergiftung; Intoxikation: -" + _intox + "%", "Cura el veneno; Intoxicación: -" + _intox + "%", "Soigne le poison; Intoxication: -" + _intox + "%", "Cura il Veleno; Intossicazione: -" + _intox + "%", "Cura Veneno; Intoxicação: -" + _intox + "%", "Leczy truciznę; Odurzenie: -" + _intox + "%", "Zehirlenmeyi iyileştirir; İntoksikasyon: -%" + _intox + "", "毒を解除; 中毒度: -" + _intox + "%", "중독 치료; 중독 수치: -" + _intox + "%"];
            return _t[_lang];
        
        case "good_pt_mana":
            var _mana = "25";
            
            if (_tier == 1)
                _mana = "100";
            else if (_tier == 2)
                _mana = "50";
            
            _t = ["Энергия: +" + _mana + "", "Energy: +" + _mana + "", "精力: +" + _mana + "", "Energie: +" + _mana + "", "Energía: +" + _mana + "", "Énergie: +" + _mana + "", "Energia: +" + _mana + "", "Energia: +" + _mana + "", "Energia: +" + _mana + "", "Enerji: +" + _mana + "", "活力: +" + _mana + "", "기력: +" + _mana + ""];
            return _t[_lang];
        
        case "good_pt_satitution":
            var _sat = "25";
            
            if (_tier == 1)
                _sat = "75";
            else if (_tier == 2)
                _sat = "50";
            
            _t = ["Голод и Жажда: -" + _sat + "%", "Hunger & Thirst: -" + _sat + "%", "饥饿度与口渴度: -" + _sat + "%", "Hunger & Durst: -" + _sat + "%", "Hambre y Sed: -" + _sat + "%", "Faim et Soif: -" + _sat + "%", "Fame e Sete: -" + _sat + "%", "Fome e Sede: -" + _sat + "%", "Głód i Pragnienie: -" + _sat + "%", "Açlık ve Susuzluk: -%" + _sat + "", "空腹と渇き: -" + _sat + "%", "공복 및 갈증: -" + _sat + "%"];
            return _t[_lang];
        
        case "good_pt_pure":
            var _rem = "1";
            
            if (_tier == 1)
                _rem = "3";
            else if (_tier == 2)
                _rem = "2";
            
            _t = ["Снимает до " + _rem + " негативных эффектов", "Removes up to " + _rem + " negative debuffs", "清除最多 " + _rem + " 个负面状态效果", "Entfernt bis zu " + _rem + " negative Schwächungen", "Elimina hasta " + _rem + " efectos negativos", "Supprime jusqu'à " + _rem + " malus actifs", "Rimuove fino a " + _rem + " penalità attive", "Remove até " + _rem + " penalidades negativas", "Usuwa do " + _rem + " negatywnych osłabień", "En fazla " + _rem + " olumsuz etkiyi kaldırır", "最大" + _rem + "個の有害効果を解除", "최대 " + _rem + "개의 부정적 효과 제거"];
            return _t[_lang];
        
        case "good_pt_stoneskin":
            _t = ["Эффект [Каменная кожа]: +Броня, +Сопр. урону", "[Stoneskin]: +Armor, +Damage Resistances", "【石肤】状态: 提升护甲值与全伤害减免", "[Steinhaut]: +Rüstung, +Schadensresistenzen", "[Piel de piedra]: +Armadura, +Resistencias", "[Peau de Pierre]: +Armure, +Résistances", "[Pelle di Pietra]: +Armatura, +Resistenza ai Danni", "[Pele de Pedra]: +Armadura, +Resistências", "[Kamienna skóra]: +Pancerz, +Odporność na obrażenia", "[Taş Deri]: +Zırh, +Hasar Dirençleri", "【石肌】状態: 防具値およびダメージ耐性上昇", "【석화】 상태: 방어력 및 피해 저항력 증가"];
            return _t[_lang];
        
        case "good_pt_regeneration":
            _t = ["Эффект [Регенерация]: ускоренное восстановление HP", "[Restoration]: High Health Restoration per turn", "【生命恢复】状态: 每回合持续恢复生命值", "[Regeneration]: Hohe Gesundheitsregeneration pro Runde", "[Regeneración]: Alta recuperación de salud por turno", "[Restauration]: Restauration de Santé élevée par tour", "[Rigenerazione]: Elevato ripristino salute per turno", "[Recuperação]: Alta regeneração de vida por turno", "[Regeneracja]: Wysokie odzyskiwanie zdrowia na turę", "[Yenilenme]: Tur başına yüksek can yenilenmesi", "【回復】状態: ターン毎のHP自然回復向上", "【재생】 상태: 턴당 높은 체력 회복률"];
            return _t[_lang];
        
        case "good_pt_accuracy":
            _t = ["Эффект [Точность]: +Крит. шанс, -Шанс неудачи", "[Accuracy]: +Crit Chance, -Fumble Chance", "【精准】状态: +暴击率, 大幅降低失误率", "[Präzision]: +Krit. Trefferchance, -Patzerchance", "[Precisión]: +Prob. crítico, -Prob. pifia", "[Précision]: +Chance de Critique, -Maladresse", "[Precisione]: +Prob. Critico, -Goffaggine", "[Precisão]: +Chance de Crítico, -Chance de Erro", "[Celność]: +Szansa na krytyk, -Szansa na błąd", "[İsabet]: +Kritik Şansı, -Hata Şansı", "【精度】状態: +クリティカル率, ファンブル率低下", "【정확】 상태: +치명타 확률, -실수 확률"];
            return _t[_lang];
        
        case "good_pt_evasive":
            _t = ["Эффект [Уклонение]: +Шанс уклонения", "[Elusiveness]: +Dodge Chance", "【灵敏】状态: +闪避率", "[Ausweichen]: +Ausweichchance", "[Evasión]: +Prob. esquivar", "[Esquive]: +Chance d'Esquive", "[Schivata]: +Prob. Schivata", "[Evasão]: +Chance de Esquiva", "[Unik]: +Szansa na unik", "[Kaçınma]: +Kaçınma Şansı", "【身躱し】状態: +回避率", "【회피】 상태: +회피 확률"];
            return _t[_lang];
        
        case "good_pt_fortifying":
            _t = ["Эффект [Крепость]: +Макс. HP, +Сопр. отбрасыванию", "[Sturdiness]: +Max HP, +Knockback Resistance", "【矫健】状态: +最大生命值, +击退抗性", "[Robustheit]: +Max. HP, +Rückstoßresistenz", "[Robustez]: +Salud máx., +Resistencia a empujes", "[Robustesse]: +PV max, +Résistance au Recul", "[Resistenza]: +Salute max, +Resistenza al Respingimento", "[Robustez]: +Vida máx., +Resistência a Empurrões", "[Krzepa]: +Maks. zdrowie, +Odporność na odrzut", "[Sağlamlık]: +Maks. Can, +Geri Savurma Direnci", "【頑健】状態: +最大HP, +ノックバック耐性", "【경화】 상태: +최대 체력, +밀치기 저항력"];
            return _t[_lang];
        
        case "good_pt_rage":
            _t = ["Эффект [Ярость]: +Урон оружием, +Крит. шанс", "[Rage]: +Weapon Damage, +Crit Chance", "【狂怒】状态: +武器伤害, +暴击率", "[Wut]: +Waffenschaden, +Krit. Trefferchance", "[Furia]: +Daño de arma, +Prob. crítico", "[Rage]: +Dégâts des armes, +Chance de Critique", "[Furia]: +Danno Arma, +Prob. Critico", "[Fúria]: +Dano de Arma, +Chance de Crítico", "[Szał]: +Obrażenia broni, +Szansa na krytyk", "[Öfke]: +Silah Hasarı, +Kritik Şansı", "【激怒】状態: +武器ダメージ, +クリティカル率", "【분노】 상태: +무기 피해, +치명타 확률"];
            return _t[_lang];
        
        case "good_pt_deadless":
            _t = ["Эффект [Смертоносность]: +Эффективность крита", "[Deadliness]: +Crit Efficiency", "【夺命】状态: +暴击伤害效率", "[Tödlichkeit]: +Krit. Effizienz", "[Mortalidad]: +Eficacia crítica", "[Léthale]: +Efficacité des Critiques", "[Letalità]: +Efficienza Critico", "[Letalidade]: +Eficiência Crítica", "[Zabójczość]: +Wydajność trafień krytycznych", "[Ölümcüllük]: +Kritik Etkinliği", "【激昂】状態: +クリティカル効果", "【무자비】 상태: +치명타 효율"];
            return _t[_lang];
        
        case "good_pt_lifesteal":
            _t = ["Эффект [Вампиризм]: похищение жизни при атаках", "[Life Drain]: Attacks drain Health", "【生命吸取】状态: 攻击造成伤害时吸取生命", "[Lebensentzug]: Angriffe entziehen Leben", "[Robo de vida]: Los ataques roban salud", "[Vol de Vie]: Les attaques drainent la Santé", "[Rubavita]: Gli attacchi prosciugano Salute", "[Roubo de Vida]: Ataques drenam Vida", "[Kradzież życia]: Ataki wysysają życie", "[Can Çalma]: Saldırılar Can çalar", "【体力吸収】状態: 攻撃命中時にHP吸収", "【생명력 흡수】 상태: 공격 시 체력 흡수"];
            return _t[_lang];
        
        case "good_pt_mana_drain":
            _t = ["Эффект [Вытягивание маны]: похищение энергии при атаках", "[Energy Drain]: Attacks drain Energy", "【精力吸取】状态: 攻击造成伤害时吸取精力", "[Energieentzug]: Angriffe entziehen Energie", "[Robo de energía]: Los ataques roban energía", "[Vol d'Énergie]: Les attaques drainent l'Énergie", "[Rubaenergia]: Gli attacchi prosciugano Energia", "[Roubo de Energia]: Ataques drenam Energia", "[Wysysanie many]: Ataki wysysają energię", "[Enerji Çalma]: Saldırılar Enerji çalar", "【活力吸収】状態: 攻撃命中時にエネルギー吸収", "【기력 흡수】 상태: 공격 시 기력 흡수"];
            return _t[_lang];
        
        case "good_pt_curiosity":
            _t = ["Эффект [Восприимчивость]: +Получаемый опыт", "[Receptivity]: +Experience Gain", "【敏锐】状态: +经验值获取", "[Aufnahmefähigkeit]: +Erfahrungsgewinn", "[Receptividad]: +Ganancia de experiencia", "[Réceptivité]: +Gain d'Expérience", "[Ricettività]: +Esperienza Ottenuta", "[Receptividade]: +Ganho de Experiência", "[Pojętność]: +Zdobywane doświadczenie", "[Kavrama]: +Tecrübe Kazanımı", "【受容力】状態: +獲得経験値", "【감수성】 상태: +경험치 획득량"];
            return _t[_lang];
        
        case "bad_pt_harm":
            _t = ["Урон здоровью: прямое нанесение урона", "Health Damage: Deals direct damage", "生命损害: 直接扣除生命值", "Gesundheitsschaden: Verursacht direkten Schaden", "Daño a la salud: Inflige daño directo", "Dégâts de Santé: Inflige des dégâts directs", "Danni alla Salute: Infligge danno diretto", "Dano à Vida: Causa dano direto", "Obrażenia życia: Zadaje bezpośrednie obrażenia", "Can Hasarı: Doğrudan hasar verir", "直接ダメージ: HP減少", "직접 피해: 체력 감소"];
            return _t[_lang];
        
        case "bad_pt_painfull":
            _t = ["Боль: сильное увеличение боли", "Pain: Causes substantial Pain", "痛苦: 剧烈增加疼痛值", "Schmerz: Verursacht starken Schmerz", "Dolor: Provoca dolor severo", "Douleur: Provoque une vive douleur", "Dolore: Provoca forte dolore", "Dor: Causa dor severa", "Ból: Powoduje silny ból", "Ağrı: Şiddetli ağrı yapar", "苦痛: 苦痛大幅増加", "고통: 극심한 고통 유발"];
            return _t[_lang];
        
        case "bad_pt_manaburn":
            _t = ["Выжигание энергии: сжигает запас энергии", "Energy Burn: Burns Energy pool", "精力损耗: 扣除当前精力值", "Energiebrand: Verbrennt Energie", "Quemadura de maná: Quema energía", "Brûlure d'Énergie: Draine l'énergie", "Brucia Energia: Consuma riserva energetica", "Queima de Energia: Queima energia", "Spalenie many: Spala zapasy energii", "Enerji Yakma: Enerjiyi tüketir", "活力消費: エネルギー喪失", "기력 소모: 기력 감소"];
            return _t[_lang];
        
        case "bad_pt_hunger":
            _t = ["Голод и Жажда: увеличение показателей", "Hunger & Thirst: Increases Hunger and Thirst", "饥渴: 增加饥饿度与口渴度", "Hunger & Durst: Erhöht Hunger und Durst", "Hambre y Sed: Aumenta hambre y sed", "Faim et Soif: Augmente la faim et la soif", "Fame e Sete: Aumenta fame e sete", "Fome e Sede: Aumenta fome e sede", "Głód i Pragnienie: Zwiększa głód i pragnienie", "Açlık ve Susuzluk: Açlık ve susuzluğu artırır", "飢えと渇き: 空腹度および渇き上昇", "공복 및 갈증: 공복과 갈증 증가"];
            return _t[_lang];
        
        case "bad_pt_drunk":
            _t = ["Опьянение: размытие зрения, +Шанс неудачи", "Drunkenness: Vision blur, +Fumble Chance", "醉酒: 视野模糊, +失误率", "Trunkenheit: Verschwommene Sicht, +Patzerchance", "Embriaguez: Vista borrosa, +Prob. pifia", "Ivresse: Vue troublée, +Maladresse", "Ubriachezza: Vista offuscata, +Goffaggine", "Embriaguez: Visão turva, +Chance de Erro", "Upojenie: Zamazany wzrok, +Szansa na błąd", "Sarhoşluk: Bulanık görme, +Hata Şansı", "酩酊: 視界歪み, +ファンブル率", "만취: 시야 흐림, +실수 확률"];
            return _t[_lang];
        
        case "bad_pt_intoxication":
            _t = ["Интоксикация: сильное увеличение токсинов", "Intoxication: Increases toxicity burden", "迷醉: 提升身体迷醉/毒素负担", "Intoxikation: Erhöht Vergiftungsgrad", "Intoxicación: Aumenta la toxicidad", "Intoxication: Augmente le niveau de toxicité", "Intossicazione: Aumenta tossicità", "Intoxicação: Aumenta a toxicidade", "Odurzenie: Zwiększa poziom toksyczności", "İntoksikasyon: Vücut toksisitesini artırır", "中毒: 中毒度上昇", "중독: 독성 수치 증가"];
            return _t[_lang];
        
        case "bad_pt_narcotic":
            _t = ["[Приход]: галлюцинации, потеря рассудка", "[Bad Trip]: Hallucinations, Sanity loss", "【心神不宁】: 产生幻觉, 损害神智", "[Horrortrip]: Halluzinationen, Verstandverlust", "[Mal viaje]: Alucinaciones, pérdida de cordura", "[Mauvais délire]: Hallucinations, perte de santé mentale", "[Bad Trip]: Allucinazioni, perdita di sanità", "[Viagem Ruim]: Alucinações, perda de sanidade", "[Zła faza]: Halucynacje, utrata poczytalności", "[Ölüm Tribi]: Halüsinasyonlar, akıl sağlığı kaybı", "【幻覚】: 視覚異常、正気度低下", "【환각】: 환각 발생, 이성 수치 감소"];
            return _t[_lang];
        
        case "bad_pt_poison":
            _t = ["Отравление: периодический урон ядом", "Poison: Deals damage over time", "毒性: 受到持续毒素伤害", "Vergiftung: Schaden über Zeit", "Veneno: Inflige daño periódico", "Poison: Dégâts sur la durée", "Veleno: Danno prolungato nel tempo", "Veneno: Causa dano contínuo", "Zatrucie: Obrażenia rozłożone w czasie", "Zehir: Zamanla hasar verir", "毒: 継続毒ダメージ", "독: 지속적인 독 피해"];
            return _t[_lang];
        
        case "bad_pt_explosion":
            _t = ["Взрыв: травмирующий урон частям тела", "Explosion: Bodypart trauma damage", "爆炸: 对身体各部位造成创伤伤害", "Explosion: Gliedmaßenschaden", "Explosión: Daño a partes del cuerpo", "Explosion: Dégâts corporels traumatiques", "Esplosione: Danni anatomici agli arti", "Explosão: Dano traumático aos membros", "Eksplozja: Obrażenia części ciała", "Patlama: Uzuv hasarı verir", "爆発: 部位ダメージ発生", "폭발: 신체 부위 외상 피해"];
            return _t[_lang];
        
        case "bad_pt_ignition":
            _t = ["Воспламенение: поджигает персонажа", "Ignition: Sets character on fire", "燃烧: 点燃角色并造成火焰伤害", "Entzündung: Setzt Charakter in Brand", "Ignición: Prende fuego al personaje", "Enflammé: Brûlures et dégâts de feu", "Incendio: Dà fuoco al personaggio", "Ignição: Incendeia o personagem", "Zapłon: Podpala postać", "Tutuşturma: Karakteri ateşe verir", "炎上: 炎上ダメージ発生", "발화: 화염 지속 피해"];
            return _t[_lang];
        
        case "bad_pt_freezing":
            _t = ["Оледенение: замедление и урон холодом", "Freezing: Slowdown and frost damage", "霜冻: 减速并造成寒霜伤害", "Frieren: Verlangsamung und Frostschaden", "Congelación: Ralentización y daño por frío", "Gel: Ralentissement et dégâts de glace", "Congelamento: Rallentamento e danno da gelo", "Congelamento: Lentidão e dano de gelo", "Zamrożenie: Spowolnienie i obrażenia od mrozu", "Donma: Yavaşlama ve soğuk hasarı", "凍結: 減速および冷気ダメージ", "빙결: 이동속도 감소 및 냉기 피해"];
            return _t[_lang];
        
        case "bad_pt_confuse":
            _t = ["Замешательство: потеря контроля над действиями", "Confusion: Disorients movement and actions", "混乱: 陷入混乱, 行动可能失控", "Verwirrung: Desorientiert Bewegung und Aktionen", "Confusión: Desorienta acciones y movimiento", "Confusion: Désoriente les mouvements", "Confusione: Disorienta movimenti e azioni", "Confusão: Desorienta movimento e ações", "Dezorientacja: Utrata kontroli nad ruchem", "Kafa Karışıklığı: Hareketleri saptırır", "混乱: 移動・行動阻害", "혼란: 이동 및 행동 제어 상실"];
            return _t[_lang];
        
        case "bad_pt_blinding":
            _t = ["Слепота: резкое снижение обзора и меткости", "Blindness: Drastically lowers vision and accuracy", "致盲: 视野范围与命中率骤降", "Blindheit: Verringert Sicht und Trefferchance drastisch", "Ceguera: Reduce drásticamente visión y puntería", "Cécité: Réduit la vision et la précision", "Cecità: Riduce drasticamente visione e precisione", "Cegueira: Reduz visão e precisão", "Ślepota: Drastycznie obniża pole widzenia i celność", "Körlük: Görüşü ve isabeti ciddi derecede düşürür", "盲目: 視覚範囲および命中率低下", "실명: 시야 및 명중률 대폭 감소"];
            return _t[_lang];
        
        case "bad_pt_weakening":
            _t = ["[Ослабление]: -Урон, -Сопротивляемости", "[Weakness]: -Damage, -Resistances", "【虚弱】: -伤害输出, -各类抗性", "[Schwäche]: -Schaden, -Resistenzen", "[Debilidad]: -Daño, -Resistencias", "[Faiblesse]: -Dégâts, -Résistances", "[Debolezza]: -Danno, -Resistenze", "[Fraqueza]: -Dano, -Resistências", "[Osłabienie]: -Obrażenia, -Odporności", "[Güçsüzlük]: -Hasar, -Dirençler", "【弱体化】: -攻撃力, -各種耐性", "【약화】: -피해량, -각종 저항력"];
            return _t[_lang];
        
        case "bad_pt_clymsy":
            _t = ["[Неуклюжесть]: -Уклонение, -Шанс попадания", "[Clumsiness]: -Dodge, -Hit Chance", "【笨拙】: -闪避率, -命中率", "[Ungeschicklichkeit]: -Ausweichen, -Trefferchance", "[Torpeza]: -Evasión, -Prob. impacto", "[Maladresse]: -Esquive, -Précision", "[Goffaggine]: -Schivata, -Prob. Colpo", "[Desajeitado]: -Esquiva, -Chance de Acerto", "[Niezdarność]: -Unik, -Szansa na trafienie", "[Beceriksizlik]: -Kaçınma, -İsabet Şansı", "【不自由】: -回避率, -命中率", "【실족】: -회피율, -명중률"];
            return _t[_lang];
        
        case "bad_pt_fragility":
            _t = ["[Хрупкость]: -Броня, -Сопротивление урону", "[Fragility]: -Armor, -Damage Resistance", "【脆弱】: -护甲值, -伤害减免", "[Gebrechlichkeit]: -Rüstung, -Schadensresistenz", "[Fragilidad]: -Armadura, -Resistencia al daño", "[Fragilité]: -Armure, -Résistance aux dégâts", "[Fragilità]: -Armatura, -Resistenza ai Danni", "[Fragilidade]: -Armadura, -Resistência a Dano", "[Kruchość]: -Pancerz, -Odporność na obrażenia", "[Kırılganlık]: -Zırh, -Hasar Direnci", "【軟化】: -防具値, -ダメージ耐性", "【유약】: -방어력, -피해 저항력"];
            return _t[_lang];
        
        case "bad_pt_sedative":
            _t = ["Снотворное: погружает в сон", "Sedation: Puts character to sleep", "安眠: 令角色陷入睡眠", "Sedierung: Versetzt in den Schlaf", "Sedación: Pone a dormir al personaje", "Sommeil: Plonge dans le sommeil", "Sedativo: Induce il sonno", "Sedação: Faz o personagem dormir", "Uśpienie: Wprowadza w stan snu", "Uyku: Karakteri uyutur", "睡眠: 眠り状態に陥る", "수면: 대상을 수면 상태로 만듦"];
            return _t[_lang];
    }
    
    return "";
}
