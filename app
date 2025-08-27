<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Yemek Analiz Sistemi</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: #333;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }

        .header {
            background: rgba(255,255,255,0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            text-align: center;
            margin-bottom: 30px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.1);
        }

        .header h1 {
            font-size: 2.5em;
            color: #2d3436;
            margin-bottom: 10px;
        }

        .header p {
            color: #636e72;
            font-size: 1.1em;
        }

        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
            gap: 30px;
        }

        .card {
            background: rgba(255,255,255,0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.1);
        }

        .card h2 {
            color: #2d3436;
            font-size: 1.5em;
            margin-bottom: 20px;
            border-bottom: 3px solid #74b9ff;
            padding-bottom: 10px;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
            margin-bottom: 20px;
        }

        .stat-card {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
        }

        .stat-value {
            font-size: 1.8em;
            font-weight: bold;
            color: #0984e3;
            margin-bottom: 5px;
        }

        .stat-label {
            color: #636e72;
            font-size: 0.9em;
        }

        .user-selector {
            margin-bottom: 20px;
        }

        .user-selector select {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #ddd;
            border-radius: 12px;
            font-size: 16px;
            background: white;
            cursor: pointer;
        }

        .user-selector select:focus {
            border-color: #74b9ff;
            outline: none;
        }

        .nutrition-bars {
            margin: 20px 0;
        }

        .nutrition-item {
            margin: 15px 0;
        }

        .nutrition-label {
            display: flex;
            justify-content: space-between;
            margin-bottom: 5px;
            font-weight: 500;
        }

        .nutrition-bar {
            background: #ecf0f1;
            height: 20px;
            border-radius: 10px;
            overflow: hidden;
        }

        .nutrition-fill {
            height: 100%;
            border-radius: 10px;
            transition: width 0.3s ease;
        }

        .protein { background: linear-gradient(90deg, #e17055, #d63031); }
        .carb { background: linear-gradient(90deg, #fdcb6e, #e17055); }
        .fat { background: linear-gradient(90deg, #a29bfe, #6c5ce7); }

        .recommendations {
            background: #f8f9fa;
            border-radius: 12px;
            padding: 20px;
            margin-top: 20px;
        }

        .recommendation {
            background: white;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 10px;
            border-left: 4px solid #00b894;
        }

        .recommendation.warning {
            border-left-color: #e17055;
        }

        .recommendation.success {
            border-left-color: #00b894;
        }

        .recommendation h4 {
            color: #2d3436;
            margin-bottom: 5px;
        }

        .recommendation p {
            color: #636e72;
            font-size: 0.9em;
            line-height: 1.4;
        }

        .orders-list, #marketResults, #profitResults, #aiResults {
            background: #f8f9fa;
            border-radius: 12px;
            padding: 15px;
            margin-bottom: 15px;
            max-height: 300px;
            overflow-y: auto;
        }

        .orders-list::-webkit-scrollbar, #marketResults::-webkit-scrollbar, #profitResults::-webkit-scrollbar, #aiResults::-webkit-scrollbar {
            width: 8px;
        }

        .orders-list::-webkit-scrollbar-track, #marketResults::-webkit-scrollbar-track, #profitResults::-webkit-scrollbar-track, #aiResults::-webkit-scrollbar-track {
            background: #f1f3f4;
            border-radius: 4px;
        }

        .orders-list::-webkit-scrollbar-thumb, #marketResults::-webkit-scrollbar-thumb, #profitResults::-webkit-scrollbar-thumb, #aiResults::-webkit-scrollbar-thumb {
            background: #74b9ff;
            border-radius: 4px;
        }

        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #ddd;
        }

        .order-item:last-child {
            border-bottom: none;
        }

        .btn {
            background: linear-gradient(135deg, #74b9ff, #0984e3);
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 12px;
            cursor: pointer;
            font-size: 16px;
            transition: all 0.3s ease;
            margin: 5px;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(116, 185, 255, 0.4);
        }

        .analysis-results {
            margin-top: 20px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 12px;
            display: none;
        }

        .analysis-results.show {
            display: block;
        }

        .tabs {
            display: flex;
            margin-bottom: 20px;
            border-radius: 12px;
            overflow: hidden;
            background: #f8f9fa;
        }

        .tab {
            flex: 1;
            padding: 15px;
            text-align: center;
            cursor: pointer;
            background: #f8f9fa;
            border: none;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .tab.active {
            background: #74b9ff;
            color: white;
        }

        .tab-content {
            display: none;
        }

        .tab-content.active {
            display: block;
        }

        @media (max-width: 768px) {
            .dashboard {
                grid-template-columns: 1fr;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🍽️ Akıllı Yemek Analiz Sistemi</h1>
            <p>WHO standartları ile beslenme analizi ve AI önerileri</p>
        </div>

        <div class="dashboard">
            <!-- Kullanıcı Seçimi ve Analiz -->
            <div class="card">
                <h2>👤 Kullanıcı Analizi</h2>
                
                <div class="user-selector">
                    <select id="userSelect" onchange="analyzeUser()">
                        <option value="">Kullanıcı seçin...</option>
                    </select>
                </div>

                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-value" id="avgCalories">-</div>
                        <div class="stat-label">Ortalama Kalori</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-value" id="orderCount">-</div>
                        <div class="stat-label">Sipariş Sayısı</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-value" id="avgSpent">-</div>
                        <div class="stat-label">Ortalama Harcama</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-value" id="vegRatio">-</div>
                        <div class="stat-label">Sebze Oranı</div>
                    </div>
                </div>

                <div class="nutrition-bars" id="nutritionBars" style="display: none;">
                    <h4>Makro Dağılım:</h4>
                    <div class="nutrition-item">
                        <div class="nutrition-label">
                            <span>Protein</span>
                            <span id="proteinLabel">0%</span>
                        </div>
                        <div class="nutrition-bar">
                            <div class="nutrition-fill protein" id="proteinBar" style="width: 0%"></div>
                        </div>
                    </div>
                    <div class="nutrition-item">
                        <div class="nutrition-label">
                            <span>Karbonhidrat</span>
                            <span id="carbLabel">0%</span>
                        </div>
                        <div class="nutrition-bar">
                            <div class="nutrition-fill carb" id="carbBar" style="width: 0%"></div>
                        </div>
                    </div>
                    <div class="nutrition-item">
                        <div class="nutrition-label">
                            <span>Yağ</span>
                            <span id="fatLabel">0%</span>
                        </div>
                        <div class="nutrition-bar">
                            <div class="nutrition-fill fat" id="fatBar" style="width: 0%"></div>
                        </div>
                    </div>
                </div>

                <div id="userRecommendations"></div>
            </div>

            <!-- Sistem Analizleri -->
            <div class="card">
                <h2>📊 Sistem Analizleri</h2>
                
                <div class="tabs">
                    <button class="tab active" onclick="showTab('market')">Market Basket</button>
                    <button class="tab" onclick="showTab('profit')">Kârlılık</button>
                    <button class="tab" onclick="showTab('ai')">AI Önerileri</button>
                </div>

                <div id="market" class="tab-content active">
                    <h4>🛒 En Popüler Kombinasyonlar</h4>
                    <p style="margin-bottom: 15px; color: #636e72;">
                        RAPOR FORMÜLÜ: Support = #(A∧B) / N, Confidence = #(A∧B) / #(A), Lift = Confidence / Support(B)
                    </p>
                    <div id="marketResults"></div>
                    <button class="btn" onclick="runMarketBasketAnalysis()">🔄 Analiz Çalıştır</button>
                </div>

                <div id="profit" class="tab-content">
                    <h4>💰 Kârlılık Analizi</h4>
                    <p style="margin-bottom: 15px; color: #636e72;">
                        RAPOR FORMÜLÜ: unit_margin = price - cost
                    </p>
                    <div id="profitResults"></div>
                    <button class="btn" onclick="runProfitAnalysis()">💸 Analiz Çalıştır</button>
                </div>

                <div id="ai" class="tab-content">
                    <h4>🤖 AI Önerileri</h4>
                    <p style="margin-bottom: 15px; color: #636e72;">
                        RAPOR: Collaborative Filtering - Benzer kullanıcı analizi
                    </p>
                    <div class="user-selector">
                        <select id="aiUserSelect">
                            <option value="">Öneri için kullanıcı seçin...</option>
                        </select>
                    </div>
                    <div id="aiResults"></div>
                    <button class="btn" onclick="runAIRecommendations()">🎯 Önerileri Getir</button>
                    <button class="btn" onclick="generateMenuRecommendations()">🍽️ Menü Önerileri</button>
                </div>
            </div>
        </div>

        <!-- Sistem İstatistikleri -->
        <div class="card" style="margin-top: 30px;">
            <h2>📈 Sistem İstatistikleri</h2>
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-value" id="totalProducts">-</div>
                    <div class="stat-label">Toplam Ürün</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value" id="totalUsers">-</div>
                    <div class="stat-label">Toplam Kullanıcı</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value" id="totalOrders">-</div>
                    <div class="stat-label">Toplam Sipariş</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value" id="avgOrderValue">-</div>
                    <div class="stat-label">Ortalama Sipariş</div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Sistem verisi - Python kodundaki logic ile aynı
        let systemData = {
            products: {},
            users: {},
            orders: []
        };

        // Sistem başlatma
        function initializeSystem() {
            console.log("🍽️ Sistem başlatılıyor...");
            createProducts();
            createUsers();
            generateOrders();
            populateUserSelects();
            updateSystemStats();
            console.log("✅ Sistem hazır!");
        }

        // Ürün verileri oluştur - Python kodundaki aynı veriler
        function createProducts() {
            const foodTemplates = [
                // Burgerler
                {name: 'Cheeseburger', cat: 'burger', cal: 600, p: 17, c: 30, f: 14},
                {name: 'Big Burger', cat: 'burger', cal: 700, p: 24, c: 44, f: 24},
                {name: 'Double Burger', cat: 'burger', cal: 775, p: 28, c: 54, f: 40},
                
                // Dönerler
                {name: 'Tavuk Döner', cat: 'doner', cal: 550, p: 17, c: 6, f: 15},
                {name: 'Et Döner', cat: 'doner', cal: 600, p: 12, c: 23, f: 11},
                
                // Pizzalar
                {name: 'Margarita Pizza', cat: 'pizza', cal: 550, p: 8, c: 35, f: 10},
                {name: 'Karışık Pizza', cat: 'pizza', cal: 644, p: 6, c: 31, f: 4},
                {name: 'Pepperoni Pizza', cat: 'pizza', cal: 580, p: 21, c: 35, f: 18},
                
                // Kebaplar
                {name: 'Adana Kebap', cat: 'kebap', cal: 520, p: 42, c: 8, f: 22},
                {name: 'Şiş Kebap', cat: 'kebap', cal: 550, p: 35, c: 5, f: 18},
                
                // Sağlıklı
                {name: 'Sebze Yemeği', cat: 'healthy', cal: 320, p: 8, c: 25, f: 5},
                {name: 'Tavuk Salata', cat: 'healthy', cal: 380, p: 25, c: 12, f: 10},
                {name: 'Yeşil Salata', cat: 'healthy', cal: 150, p: 5, c: 15, f: 8},
                
                // İçecekler
                {name: 'Kola', cat: 'drink', cal: 150, p: 0, c: 39, f: 0},
                {name: 'İced Tea', cat: 'drink', cal: 100, p: 0, c: 25, f: 0},
                {name: 'Ayran', cat: 'drink', cal: 45, p: 3, c: 5, f: 2},
                {name: 'Meyve Suyu', cat: 'drink', cal: 120, p: 1, c: 28, f: 0},
                {name: 'Su', cat: 'drink', cal: 0, p: 0, c: 0, f: 0}
            ];

            foodTemplates.forEach((template, i) => {
                let price;
                if (['burger', 'pizza', 'kebap'].includes(template.cat)) {
                    price = Math.random() * 15 + 250; 
                } else if (template.cat === 'doner') {
                    price = Math.random() * 10 + 200; 
                } else if (template.cat === 'healthy') {
                    price = Math.random() * 8 + 200; 
                } else {
                    price = Math.random() * 7 + 50; 
                }
                
                const cost = price * (Math.random() * 0.2 + 0.4); // %40-60 maliyet

                systemData.products[i + 1] = {
                    name: template.name,
                    category: template.cat,
                    calories: template.cal,
                    protein: template.p,
                    carb: template.c,
                    fat: template.f,
                    price: Math.round(price * 10) / 10,
                    cost: Math.round(cost * 10) / 10
                };
            });
        }

        // Kullanıcı profilleri oluştur
        function createUsers() {
            const profiles = {
                meat: ['burger', 'kebap', 'doner'],
                healthy: ['healthy'],
                fast_food: ['burger', 'pizza'],
                balanced: ['healthy', 'burger', 'doner']
            };
            
            const names = ['Ahmet', 'Elif', 'Can', 'Zeynep', 'Mehmet', 'Ayşe'];
            const profileKeys = Object.keys(profiles);
            
            names.forEach((name, i) => {
                const profileType = profileKeys[Math.floor(Math.random() * profileKeys.length)];
                systemData.users[i + 1] = {
                    name: name,
                    profile: profileType,
                    preferences: profiles[profileType]
                };
            });
        }

        // Sipariş geçmişi oluştur
        function generateOrders() {
            let orderId = 1;
            const today = new Date();
            
            // Son 15 gün için siparişler
            for (let daysAgo = 0; daysAgo < 15; daysAgo++) {
                const date = new Date(today);
                date.setDate(today.getDate() - daysAgo);
                
                Object.keys(systemData.users).forEach(userId => {
                    if (Math.random() < 0.7) { // %70 sipariş olasılığı
                        const user = systemData.users[userId];
                        const userPrefs = user.preferences;
                        
                        // Ana ürün seç
                        const mainProducts = Object.entries(systemData.products).filter(([id, prod]) => 
                            userPrefs.includes(prod.category)
                        );
                        
                        if (mainProducts.length > 0) {
                            const [mainProdId] = mainProducts[Math.floor(Math.random() * mainProducts.length)];
                            const mainProduct = systemData.products[mainProdId];
                            
                            systemData.orders.push({
                                order_id: orderId,
                                user_id: parseInt(userId),
                                product_id: parseInt(mainProdId),
                                qty: 1,
                                timestamp: date,
                                unit_price: mainProduct.price,
                                unit_cost: mainProduct.cost
                            });
                            
                            // %70 ihtimalle içecek ekle
                            if (Math.random() < 0.7) {
                                const drinks = Object.entries(systemData.products).filter(([id, prod]) => 
                                    prod.category === 'drink'
                                );
                                if (drinks.length > 0) {
                                    const [drinkId] = drinks[Math.floor(Math.random() * drinks.length)];
                                    const drink = systemData.products[drinkId];
                                    
                                    systemData.orders.push({
                                        order_id: orderId,
                                        user_id: parseInt(userId),
                                        product_id: parseInt(drinkId),
                                        qty: 1,
                                        timestamp: date,
                                        unit_price: drink.price,
                                        unit_cost: drink.cost
                                    });
                                }
                            }
                            orderId++;
                        }
                    }
                });
            }
        }

        // Kullanıcı seçim listelerini doldur
        function populateUserSelects() {
            const userSelect = document.getElementById('userSelect');
            const aiUserSelect = document.getElementById('aiUserSelect');
            
            userSelect.innerHTML = '<option value="">Kullanıcı seçin...</option>';
            aiUserSelect.innerHTML = '<option value="">Öneri için kullanıcı seçin...</option>';
            
            Object.entries(systemData.users).forEach(([id, user]) => {
                const option = `<option value="${id}">${user.name} (${user.profile})</option>`;
                userSelect.innerHTML += option;
                aiUserSelect.innerHTML += option;
            });
        }

        // Sistem istatistiklerini güncelle
        function updateSystemStats() {
            document.getElementById('totalProducts').textContent = Object.keys(systemData.products).length;
            document.getElementById('totalUsers').textContent = Object.keys(systemData.users).length;
            document.getElementById('totalOrders').textContent = systemData.orders.length;
            
            const avgOrderValue = systemData.orders.reduce((sum, order) => sum + order.unit_price, 0) / systemData.orders.length;
            document.getElementById('avgOrderValue').textContent = `₺${avgOrderValue.toFixed(1)}`;
        }

        // Kullanıcı analizi - Python kodundaki aynı logic
        function analyzeUser() {
            const userId = parseInt(document.getElementById('userSelect').value);
            if (!userId) return;

            const user = systemData.users[userId];
            const weekAgo = new Date();
            weekAgo.setDate(weekAgo.getDate() - 7);
            
            const userOrders = systemData.orders.filter(o => 
                o.user_id === userId && o.timestamp >= weekAgo
            );

            if (userOrders.length === 0) {
                document.getElementById('avgCalories').textContent = '0';
                document.getElementById('orderCount').textContent = '0';
                document.getElementById('avgSpent').textContent = '₺0';
                document.getElementById('vegRatio').textContent = '0%';
                return;
            }

            // Beslenme hesaplamaları
            const totalCalories = userOrders.reduce((sum, o) => 
                sum + systemData.products[o.product_id].calories, 0);
            const avgCalories = totalCalories / userOrders.length;

            const totalProtein = userOrders.reduce((sum, o) => 
                sum + systemData.products[o.product_id].protein, 0);
            const totalCarb = userOrders.reduce((sum, o) => 
                sum + systemData.products[o.product_id].carb, 0);
            const totalFat = userOrders.reduce((sum, o) => 
                sum + systemData.products[o.product_id].fat, 0);

            const totalMacro = totalProtein + totalCarb + totalFat;
            const proteinPct = totalMacro > 0 ? (totalProtein / totalMacro) * 100 : 0;
            const carbPct = totalMacro > 0 ? (totalCarb / totalMacro) * 100 : 0;
            const fatPct = totalMacro > 0 ? (totalFat / totalMacro) * 100 : 0;

            const healthyCount = userOrders.filter(o => 
                systemData.products[o.product_id].category === 'healthy').length;
            const vegPct = (healthyCount / userOrders.length) * 100;

            const totalSpent = userOrders.reduce((sum, o) => sum + o.unit_price, 0);
            const avgSpent = totalSpent / userOrders.length;

            // UI güncelle
            document.getElementById('avgCalories').textContent = Math.round(avgCalories);
            document.getElementById('orderCount').textContent = userOrders.length;
            document.getElementById('avgSpent').textContent = `₺${avgSpent.toFixed(1)}`;
            document.getElementById('vegRatio').textContent = `${vegPct.toFixed(1)}%`;

            // Makro barları güncelle
            document.getElementById('nutritionBars').style.display = 'block';
            document.getElementById('proteinBar').style.width = `${proteinPct}%`;
            document.getElementById('carbBar').style.width = `${carbPct}%`;
            document.getElementById('fatBar').style.width = `${fatPct}%`;
            document.getElementById('proteinLabel').textContent = `${proteinPct.toFixed(1)}%`;
            document.getElementById('carbLabel').textContent = `${carbPct.toFixed(1)}%`;
            document.getElementById('fatLabel').textContent = `${fatPct.toFixed(1)}%`;

            // WHO önerileri - Python kodundaki aynı logic
            showWHORecommendations({avgCalories, proteinPct, fatPct, vegPct});
        }

        // WHO önerileri göster
        function showWHORecommendations(stats) {
            const recommendations = [];
            
            // Öğün başı kalori kontrolü (WHO günlük 1800-2500 ÷ 3 = 600-850)
            if (stats.avgCalories > 850) {
                const excess = stats.avgCalories - 850;
                recommendations.push({
                    type: 'warning',
                    title: '⚠️ Kalori Fazlası',
                    text: `Öğün kalorisi yüksek: ${stats.avgCalories.toFixed(0)} kcal (WHO limit: 850 kcal, fazla: +${excess.toFixed(0)})`
                });
            } else if (stats.avgCalories < 500) {
                const deficit = 500 - stats.avgCalories;
                recommendations.push({
                    type: 'warning',
                    title: '⚠️ Kalori Eksikliği',
                    text: `Öğün kalorisi düşük: ${stats.avgCalories.toFixed(0)} kcal (WHO minimum: 500 kcal, eksik: -${deficit.toFixed(0)})`
                });
            }

            // Protein kontrolü
            if (stats.proteinPct > 25) {
                recommendations.push({
                    type: 'warning',
                    title: '⚠️ Fazla Protein',
                    text: `Öğünde fazla protein: %${stats.proteinPct.toFixed(1)} (WHO ideal: %10-15)`
                });
            } else if (stats.proteinPct < 10) {
                recommendations.push({
                    type: 'warning',
                    title: '⚠️ Az Protein',
                    text: `Öğünde az protein: %${stats.proteinPct.toFixed(1)} → Et/tavuk/balık ekle`
                });
            }

            // Yağ kontrolü
            if (stats.fatPct > 30) {
                recommendations.push({
                    type: 'warning',
                    title: '⚠️ Fazla Yağ',
                    text: `Öğünde fazla yağ: %${stats.fatPct.toFixed(1)} (WHO limit: <%30) → Kızartma yerine ızgara`
                });
            }

            // Sebze kontrolü
            if (stats.vegPct < 20) {
                recommendations.push({
                    type: 'warning',
                    title: '⚠️ Az Sebze',
                    text: `Öğünde az sebze: %${stats.vegPct.toFixed(1)} → Her öğünde 1 porsiyon sebze ekle`
                });
            }

            // Pozitif mesajlar
            if (stats.avgCalories >= 600 && stats.avgCalories <= 800) {
                recommendations.push({
                    type: 'success',
                    title: '✅ Kalori Dengesi İdeal',
                    text: 'Öğün kalorisi WHO standartlarında!'
                });
            }
            
            if (stats.proteinPct >= 12 && stats.proteinPct <= 18) {
                recommendations.push({
                    type: 'success',
                    title: '✅ Protein Dengesi Perfect',
                    text: 'Protein oranı WHO standartlarında!'
                });
            }

            if (stats.fatPct <= 25) {
                recommendations.push({
                    type: 'success',
                    title: '✅ Yağ Oranı Sağlıklı',
                    text: 'Yağ oranı öğün için ideal seviyede!'
                });
            }

            if (stats.vegPct >= 25) {
                recommendations.push({
                    type: 'success',
                    title: '✅ Sebze Tüketimi Mükemmel',
                    text: 'Sebze oranı harika (öğün başı 1+ porsiyon)!'
                });
            }

            // Önerileri göster
            const container = document.getElementById('userRecommendations');
            if (recommendations.length === 0) {
                container.innerHTML = `
                    <div class="recommendation success">
                        <h4>✅ WHO Standartlarında</h4>
                        <p>Öğün dengesi WHO standartlarına uygun!</p>
                    </div>
                `;
            } else {
                container.innerHTML = `
                    <h4>💊 WHO Önerileri (Öğün Bazlı):</h4>
                    ${recommendations.map(rec => `
                        <div class="recommendation ${rec.type}">
                            <h4>${rec.title}</h4>
                            <p>${rec.text}</p>
                        </div>
                    `).join('')}
                `;
            }
        }

        // Market Basket Analizi - Python kodundaki Association Rules logic
        function runMarketBasketAnalysis() {
            const baskets = {};
            
            // Sepetleri oluştur (aynı order_id = bir sepet)
            systemData.orders.forEach(order => {
                if (!baskets[order.order_id]) {
                    baskets[order.order_id] = [];
                }
                baskets[order.order_id].push(order.product_id);
            });

            // İkili kombinasyonları bul
            const pairs = [];
            Object.values(baskets).forEach(basket => {
                if (basket.length >= 2) {
                    for (let i = 0; i < basket.length; i++) {
                        for (let j = i + 1; j < basket.length; j++) {
                            const pair = [basket[i], basket[j]].sort().join('-');
                            pairs.push(pair);
                        }
                    }
                }
            });

            // Frekans sayımları
            const pairCounts = {};
            const productCounts = {};
            
            pairs.forEach(pair => {
                pairCounts[pair] = (pairCounts[pair] || 0) + 1;
            });

            Object.values(baskets).forEach(basket => {
                basket.forEach(productId => {
                    productCounts[productId] = (productCounts[productId] || 0) + 1;
                });
            });

            const N = Object.keys(baskets).length;

            // En popüler kombinasyonları hesapla
            const results = Object.entries(pairCounts)
                .map(([pair, count]) => {
                    const [pid1, pid2] = pair.split('-').map(Number);
                    const support = count / N;
                    const confidence = count / productCounts[pid1];
                    const supportB = productCounts[pid2] / N;
                    const lift = confidence / supportB;

                    return {
                        pid1, pid2, count, support, confidence, lift,
                        name1: systemData.products[pid1].name,
                        name2: systemData.products[pid2].name
                    };
                })
                .sort((a, b) => b.count - a.count)
                .slice(0, 10);

            // Sonuçları göster
            const container = document.getElementById('marketResults');
            if (results.length === 0) {
                container.innerHTML = '<p>❌ Yeterli kombinasyon verisi yok.</p>';
                return;
            }

            container.innerHTML = `
                <p><strong>📊 Toplam sepet: ${N}</strong></p>
                ${results.map((r, i) => `
                    <div class="recommendation">
                        <h4>#${i+1} ${r.name1} + ${r.name2}</h4>
                        <p>
                            • Birlikte: ${r.count} kez<br>
                            • Support: ${r.support.toFixed(3)}<br>
                            • Confidence: ${r.confidence.toFixed(3)}<br>
                            • Lift: ${r.lift.toFixed(3)}
                            ${r.lift > 1.5 ? ' → <strong>Güçlü pozitif ilişki!</strong>' : ''}
                        </p>
                    </div>
                `).join('')}
            `;
        }

        // Kârlılık Analizi - Python kodundaki logic
        function runProfitAnalysis() {
            const margins = Object.entries(systemData.products).map(([id, product]) => {
                const margin = product.price - product.cost;
                const marginPct = (margin / product.price) * 100;
                return { id, name: product.name, margin, marginPct, price: product.price, cost: product.cost };
            }).sort((a, b) => b.margin - a.margin);

            const container = document.getElementById('profitResults');
            container.innerHTML = `
                <h4>📊 En Karlı Ürünler:</h4>
                ${margins.slice(0, 6).map((m, i) => `
                    <div class="recommendation success">
                        <h4>#${i+1} ${m.name}</h4>
                        <p>₺${m.price.toFixed(1)} - ₺${m.cost.toFixed(1)} = ₺${m.margin.toFixed(2)} (%${m.marginPct.toFixed(1)})</p>
                    </div>
                `).join('')}
                
                <h4>📊 En Az Karlı:</h4>
                ${margins.slice(-4).map((m, i) => `
                    <div class="recommendation warning">
                        <h4>#${margins.length - 3 + i} ${m.name}</h4>
                        <p>₺${m.price.toFixed(1)} - ₺${m.cost.toFixed(1)} = ₺${m.margin.toFixed(2)} (%${m.marginPct.toFixed(1)})</p>
                    </div>
                `).join('')}

                <h4>💡 Restoran Önerisi:</h4>
                <div class="recommendation">
                    <h4>En karlı ürün: ${margins[0].name}</h4>
                    <p>Bu ürünü daha çok öner! (₺${margins[0].margin.toFixed(2)} kar)</p>
                </div>
            `;
        }

        // AI Önerileri - Python kodundaki Collaborative Filtering logic
        function runAIRecommendations() {
            const userId = parseInt(document.getElementById('aiUserSelect').value);
            if (!userId) {
                document.getElementById('aiResults').innerHTML = '<p>❌ Lütfen kullanıcı seçin.</p>';
                return;
            }

            const user = systemData.users[userId];
            const userProducts = systemData.orders
                .filter(o => o.user_id === userId)
                .map(o => o.product_id);

            if (userProducts.length === 0) {
                document.getElementById('aiResults').innerHTML = '<p>❌ Kullanıcının sipariş geçmişi yok.</p>';
                return;
            }

            // En çok sipariş ettikleri
            const productCounts = {};
            userProducts.forEach(pid => {
                productCounts[pid] = (productCounts[pid] || 0) + 1;
            });
            
            const topProducts = Object.entries(productCounts)
                .sort((a, b) => b[1] - a[1])
                .slice(0, 3);

            // Benzer kullanıcıları bul - Jaccard similarity
            const recommendations = [];
            Object.entries(systemData.users).forEach(([otherId, otherUser]) => {
                if (parseInt(otherId) === userId) return;

                const otherProducts = systemData.orders
                    .filter(o => o.user_id === parseInt(otherId))
                    .map(o => o.product_id);

                const common = userProducts.filter(p => otherProducts.includes(p));
                const union = [...new Set([...userProducts, ...otherProducts])];

                if (common.length >= 2 && union.length > 0) {
                    const similarity = common.length / union.length;
                    
                    // Farklı ürünlerini öner
                    const different = otherProducts.filter(p => !userProducts.includes(p));
                    different.forEach(prodId => {
                        recommendations.push({ prodId, similarity, otherUser: otherUser.name });
                    });
                }
            });

            // Skor bazlı sıralama
            const recScores = {};
            recommendations.forEach(rec => {
                if (!recScores[rec.prodId]) {
                    recScores[rec.prodId] = { score: 0, users: [] };
                }
                recScores[rec.prodId].score += rec.similarity;
                recScores[rec.prodId].users.push(rec.otherUser);
            });

            const topRecs = Object.entries(recScores)
                .sort((a, b) => b[1].score - a[1].score)
                .slice(0, 5);

            // Sonuçları göster
            const container = document.getElementById('aiResults');
            container.innerHTML = `
                <h4>📊 ${user.name} Profili: ${user.profile}</h4>
                
                <h4>📊 En Sevdiği Ürünler:</h4>
                ${topProducts.map(([pid, count]) => `
                    <div class="recommendation">
                        <h4>${systemData.products[pid].name}</h4>
                        <p>${count} kez sipariş etti</p>
                    </div>
                `).join('')}

                ${topRecs.length > 0 ? `
                    <h4>🎯 AI Önerileri (Collaborative Filtering):</h4>
                    ${topRecs.map(([prodId, data]) => `
                        <div class="recommendation success">
                            <h4>${systemData.products[prodId].name}</h4>
                            <p>Benzer kullanıcılar: ${data.users.slice(0,2).join(', ')} (Skor: ${data.score.toFixed(2)})</p>
                        </div>
                    `).join('')}
                ` : `
                    <h4>🎯 Profil Bazlı Öneriler:</h4>
                    <div class="recommendation">
                        <h4>Profiline Uygun Seçenekler</h4>
                        <p>Henüz yeterli benzer kullanıcı bulunamadı.</p>
                    </div>
                `}
            `;
        }

        // Menu recommendations
        function generateMenuRecommendations() {
            const userId = parseInt(document.getElementById('aiUserSelect').value);
            if (!userId) {
                document.getElementById('aiResults').innerHTML = '<p>Lütfen kullanıcı seçin.</p>';
                return;
            }

            const user = systemData.users[userId];
            
            const menuRecommendations = [
                {
                    type: 'Günün Menüsü',
                    items: getRandomMenu(),
                    reason: 'Ana yemek + içecek'
                },
                {
                    type: 'Sağlıklı Menü',
                    items: getHealthyMenu(),
                    reason: 'Düşük kalori seçenekleri'
                },
                {
                    type: 'Geleneksel Menü',
                    items: getTraditionalMenu(),
                    reason: 'Klasik lezzetler'
                },
                {
                    type: 'Ekonomik Menü',
                    items: getEconomicMenu(),
                    reason: 'En uygun fiyatlar'
                }
            ];

            document.getElementById('aiResults').innerHTML = `
                <h4>🍽️ ${user.name} için Menü Önerileri:</h4>
                ${menuRecommendations.map((menu, i) => `
                    <div class="recommendation">
                        <h4>#${i+1} ${menu.type}</h4>
                        <p><strong>Ana:</strong> ${menu.items.main}<br>
                        <strong>İçecek:</strong> ${menu.items.drink}<br>
                        <strong>Sebep:</strong> ${menu.reason}<br>
                        <strong>Toplam:</strong> ~${menu.items.totalCal} kcal | ₺${menu.items.totalPrice.toFixed(1)}</p>
                    </div>
                `).join('')}
            `;
        }

        function getRandomMenu() {
            const mains = Object.values(systemData.products).filter(p => 
                ['burger', 'pizza', 'kebap', 'doner', 'healthy'].includes(p.category)
            );
            const drinks = Object.values(systemData.products).filter(p => p.category === 'drink');
            
            const main = mains[Math.floor(Math.random() * mains.length)];
            const drink = drinks[Math.floor(Math.random() * drinks.length)];

            return {
                main: main.name,
                drink: drink.name,
                totalCal: main.calories + drink.calories,
                totalPrice: main.price + drink.price
            };
        }

        function getHealthyMenu() {
            const healthyMains = Object.values(systemData.products).filter(p => 
                p.category === 'healthy' || p.calories < 400
            );
            const healthyDrinks = Object.values(systemData.products).filter(p => 
                p.category === 'drink' && ['Ayran', 'Su'].includes(p.name)
            );
            
            const main = healthyMains[Math.floor(Math.random() * healthyMains.length)];
            const drink = healthyDrinks[Math.floor(Math.random() * healthyDrinks.length)];

            return {
                main: main.name,
                drink: drink.name,
                totalCal: main.calories + drink.calories,
                totalPrice: main.price + drink.price
            };
        }

        function getTraditionalMenu() {
            const traditionalMains = Object.values(systemData.products).filter(p => 
                ['kebap', 'doner'].includes(p.category)
            );
            const traditionalDrinks = Object.values(systemData.products).filter(p => 
                p.category === 'drink' && ['Ayran', 'Su'].includes(p.name)
            );
            
            const main = traditionalMains[Math.floor(Math.random() * traditionalMains.length)];
            const drink = traditionalDrinks[Math.floor(Math.random() * traditionalDrinks.length)];

            return {
                main: main.name,
                drink: drink.name,
                totalCal: main.calories + drink.calories,
                totalPrice: main.price + drink.price
            };
        }

        function getEconomicMenu() {
            const allMains = Object.values(systemData.products).filter(p => 
                ['burger', 'pizza', 'kebap', 'doner', 'healthy'].includes(p.category)
            );
            const cheapMains = allMains.sort((a, b) => a.price - b.price).slice(0, 5);
            const cheapDrinks = Object.values(systemData.products).filter(p => 
                p.category === 'drink'
            ).sort((a, b) => a.price - b.price).slice(0, 3);
            
            const main = cheapMains[Math.floor(Math.random() * cheapMains.length)];
            const drink = cheapDrinks[Math.floor(Math.random() * cheapDrinks.length)];

            return {
                main: main.name,
                drink: drink.name,
                totalCal: main.calories + drink.calories,
                totalPrice: main.price + drink.price
            };
        }

        // Tab değiştirme
        function showTab(tabName) {
            // Tüm tabları gizle
            document.querySelectorAll('.tab-content').forEach(tab => {
                tab.classList.remove('active');
            });
            document.querySelectorAll('.tab').forEach(tab => {
                tab.classList.remove('active');
            });

            // Seçili tabı göster
            document.getElementById(tabName).classList.add('active');
            event.target.classList.add('active');
        }

        // Sayfa yüklendiğinde sistemi başlat
        document.addEventListener('DOMContentLoaded', function() {
            initializeSystem();
            
            // İlk analizi otomatik çalıştır
            setTimeout(() => {
                runMarketBasketAnalysis();
                runProfitAnalysis();
            }, 500);
        });
    </script>
</body>
</html>
