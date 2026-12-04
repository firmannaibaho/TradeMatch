-- ============================================================================
-- TRADEMATCH: SEED 24 DEMO ITEMS (MULTI-ANGLE PHOTOS) UNTUK SEMUA AKUN AKTIF
-- ============================================================================
-- Cara menjalankan:
-- 1. Buka Supabase Dashboard -> SQL Editor -> New Query
-- 2. Copy-paste seluruh isi file ini, lalu klik "Run"
--
-- Fitur skrip ini:
-- - Otomatis mengambil SEMUA akun yang sudah terdaftar di public.users
-- - Membagikan 24 barang realistis secara merata (round-robin) ke semua akun
-- - Setiap barang memiliki 3-4 foto BARANG YANG SAMA dari berbagai angle
-- - Sudah mengisi items, item_images (display_order 0..3), dan item_wants
-- - Aman dijalankan ulang (tidak menduplikasi judul yang sama pada akun sama)
-- ============================================================================

DO $$
DECLARE
  v_users UUID[];
  v_user_count INT;
  v_idx INT := 0;
  v_owner UUID;
  v_cat_id BIGINT;
  v_want_cat_id BIGINT;
  v_item_id BIGINT;
  v_img TEXT;
  v_order INT;
  v_rec RECORD;
BEGIN
  -- Ambil seluruh akun yang sudah ada di public.users
  SELECT ARRAY_AGG(id ORDER BY created_at ASC) INTO v_users FROM public.users;
  v_user_count := COALESCE(array_length(v_users, 1), 0);

  IF v_user_count = 0 THEN
    RAISE EXCEPTION 'Tidak ada akun di tabel public.users. Silakan daftar akun terlebih dahulu.';
  END IF;

  FOR v_rec IN
    SELECT * FROM (VALUES
      -- 1. Laptop MacBook Pro 14 (3 angle)
      (
        'MacBook Pro 14 Inch M1 Pro Space Grey',
        'Spesifikasi: Chip Apple M1 Pro, RAM 16GB, SSD 512GB, layar Liquid Retina XDR 14 inci 120Hz. Battery health 92%, mulus tanpa penyok, charger MagSafe 67W original lengkap dengan box.',
        'Electronics', 'like_new', 16500000::numeric,
        'Medan Baru', 3.5752, 98.6562,
        'Kamera Mirrorless Sony / iPad Pro',
        ARRAY['Electronics', 'Collectibles'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/laptops/apple-macbook-pro-14-inch-space-grey/1.webp',
          'https://cdn.dummyjson.com/product-images/laptops/apple-macbook-pro-14-inch-space-grey/2.webp',
          'https://cdn.dummyjson.com/product-images/laptops/apple-macbook-pro-14-inch-space-grey/3.webp'
        ]
      ),
      -- 2. Asus Zenbook Pro Dual Screen (3 angle)
      (
        'ASUS Zenbook Pro Duo Dual Screen',
        'Laptop layar ganda ScreenPad Plus, Intel Core i7 Gen 12, RAM 16GB, SSD 1TB NVMe, RTX 3060. Cocok untuk desain grafis, video editing, dan coding. Kondisi normal semua port berfungsi.',
        'Electronics', 'good', 14000000::numeric,
        'Padang Bulan, Medan', 3.5594, 98.6552,
        'MacBook Air M2 atau PC Gaming Mini ITX',
        ARRAY['Electronics', 'Games'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/laptops/asus-zenbook-pro-dual-screen-laptop/1.webp',
          'https://cdn.dummyjson.com/product-images/laptops/asus-zenbook-pro-dual-screen-laptop/2.webp',
          'https://cdn.dummyjson.com/product-images/laptops/asus-zenbook-pro-dual-screen-laptop/3.webp'
        ]
      ),
      -- 3. Lenovo Yoga 920 (3 angle)
      (
        'Lenovo Yoga 920 Touchscreen 2-in-1',
        'Laptop lipat 360 derajat, layar sentuh Full HD IPS 13.9 inci, Intel Core i7, RAM 16GB, SSD 512GB, sudah termasuk stylus pen. Engsel watchband kokoh, baterai tahan 6 jam.',
        'Electronics', 'good', 7200000::numeric,
        'Setia Budi, Medan', 3.5621, 98.6348,
        'Tablet Samsung Tab S8 atau iPad',
        ARRAY['Electronics'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/laptops/lenovo-yoga-920/1.webp',
          'https://cdn.dummyjson.com/product-images/laptops/lenovo-yoga-920/2.webp',
          'https://cdn.dummyjson.com/product-images/laptops/lenovo-yoga-920/3.webp'
        ]
      ),
      -- 4. Dell XPS 13 (3 angle)
      (
        'Dell XPS 13 9300 Ultrabook Ringan',
        'Ultrabook premium bezel super tipis, Intel Core i7, RAM 16GB, SSD 512GB, bobot hanya 1,2 kg. Sangat enak dibawa ke kampus atau kerja mobile. Body aluminium CNC mulus.',
        'Electronics', 'like_new', 9800000::numeric,
        'Medan Selayang', 3.5535, 98.6279,
        'iPhone 13 Pro atau Konsol PS5',
        ARRAY['Electronics', 'Games'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/laptops/new-dell-xps-13-9300-laptop/1.webp',
          'https://cdn.dummyjson.com/product-images/laptops/new-dell-xps-13-9300-laptop/2.webp',
          'https://cdn.dummyjson.com/product-images/laptops/new-dell-xps-13-9300-laptop/3.webp'
        ]
      ),
      -- 5. iPhone 13 Pro (3 angle)
      (
        'iPhone 13 Pro 256GB Graphite iBox',
        'Resmi iBox IMEI aman permanen, Face ID & True Tone aktif, layar ProMotion 120Hz mulus terpasang tempered glass. Battery health 88%, kamera 3 lensa super jernih.',
        'Electronics', 'like_new', 9500000::numeric,
        'Medan Kota', 3.5896, 98.6738,
        'Laptop Ultrabook atau iPad Mini + aksesoris',
        ARRAY['Electronics'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/smartphones/iphone-13-pro/1.webp',
          'https://cdn.dummyjson.com/product-images/smartphones/iphone-13-pro/2.webp',
          'https://cdn.dummyjson.com/product-images/smartphones/iphone-13-pro/3.webp'
        ]
      ),
      -- 6. Samsung Galaxy S10 (3 angle)
      (
        'Samsung Galaxy S10 8/128GB Prism White',
        'Layar Dynamic AMOLED melengkung jernih tanpa shadow/burn-in. Kamera triple lensa dengan ultra-wide, masih ada jack audio 3.5mm dan slot microSD. Cocok untuk HP kedua.',
        'Electronics', 'good', 2400000::numeric,
        'Medan Johor', 3.5324, 98.6761,
        'Sneakers Nike/Puma atau Smartwatch',
        ARRAY['Fashion', 'Electronics'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s10/1.webp',
          'https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s10/2.webp',
          'https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s10/3.webp'
        ]
      ),
      -- 7. Oppo F19 Pro Plus (3 angle)
      (
        'OPPO F19 Pro+ 5G 8/128GB Fullset',
        'HP tipis ringan layar Super AMOLED 6,4 inci, fast charging 50W, jaringan 5G lancar. Pemakaian pribadi terawat, lengkap kotak, kabel, dan softcase.',
        'Electronics', 'good', 2650000::numeric,
        'Sunggal, Medan', 3.5844, 98.6184,
        'AirPods / Earbuds atau Peralatan Dapur',
        ARRAY['Electronics', 'Home & Garden'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/smartphones/oppo-f19-pro-plus/1.webp',
          'https://cdn.dummyjson.com/product-images/smartphones/oppo-f19-pro-plus/2.webp',
          'https://cdn.dummyjson.com/product-images/smartphones/oppo-f19-pro-plus/3.webp'
        ]
      ),
      -- 8. Realme XT (3 angle)
      (
        'Realme XT 8/128GB Kamera 64MP',
        'Snapdragon 712, layar Super AMOLED fingerprint di layar, kamera utama 64MP tajam. Baterai awet seharian, tidak pernah bongkar atau servis.',
        'Electronics', 'fair', 1750000::numeric,
        'Helvetia, Medan', 3.6061, 98.6345,
        'Sepatu Olahraga atau Jam Tangan Kulit',
        ARRAY['Fashion', 'Sports'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/smartphones/realme-xt/1.webp',
          'https://cdn.dummyjson.com/product-images/smartphones/realme-xt/2.webp',
          'https://cdn.dummyjson.com/product-images/smartphones/realme-xt/3.webp'
        ]
      ),
      -- 9. iPad Mini 2021 (4 angle)
      (
        'iPad Mini 6 (2021) 64GB Starlight Wi-Fi',
        'Chip A15 Bionic super kencang, port USB-C, layar Liquid Retina 8,3 inci, support Apple Pencil 2. Cocok untuk mencatat kuliah, baca jurnal, atau main game. Mulus 97%.',
        'Electronics', 'like_new', 6200000::numeric,
        'Padang Bulan, Medan', 3.5630, 98.6590,
        'Laptop Ringan atau Samsung Tab S8',
        ARRAY['Electronics', 'Books'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/tablets/ipad-mini-2021-starlight/1.webp',
          'https://cdn.dummyjson.com/product-images/tablets/ipad-mini-2021-starlight/2.webp',
          'https://cdn.dummyjson.com/product-images/tablets/ipad-mini-2021-starlight/3.webp',
          'https://cdn.dummyjson.com/product-images/tablets/ipad-mini-2021-starlight/4.webp'
        ]
      ),
      -- 10. Samsung Galaxy Tab S8 Plus (4 angle)
      (
        'Samsung Galaxy Tab S8+ 12.4 Inch + S-Pen',
        'Layar Super AMOLED 120Hz luas banget, Snapdragon 8 Gen 1, RAM 8/128GB, sudah termasuk S-Pen magnetik original & Samsung DeX. Sangat cocok buat menggambar dan skripsi.',
        'Electronics', 'like_new', 8500000::numeric,
        'Medan Baru', 3.5718, 98.6615,
        'MacBook / Laptop Windows setara',
        ARRAY['Electronics'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/tablets/samsung-galaxy-tab-s8-plus-grey/1.webp',
          'https://cdn.dummyjson.com/product-images/tablets/samsung-galaxy-tab-s8-plus-grey/2.webp',
          'https://cdn.dummyjson.com/product-images/tablets/samsung-galaxy-tab-s8-plus-grey/3.webp',
          'https://cdn.dummyjson.com/product-images/tablets/samsung-galaxy-tab-s8-plus-grey/4.webp'
        ]
      ),
      -- 11. Apple AirPods (3 angle)
      (
        'Apple AirPods Original + Charging Case',
        'Suara jernih, koneksi instan ke iPhone/iPad/Mac, baterai case masih tahan 4-5x isi ulang. Sudah dibersihkan higienis, fungsi tap & mic normal semua.',
        'Electronics', 'good', 1350000::numeric,
        'Setia Budi, Medan', 3.5680, 98.6380,
        'Sneakers size 42 atau Kacamata Hitam',
        ARRAY['Fashion', 'Other'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods/1.webp',
          'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods/2.webp',
          'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods/3.webp'
        ]
      ),
      -- 12. Apple Watch Series 4 Gold (3 angle)
      (
        'Apple Watch Series 4 44mm Gold Aluminium',
        'Smartwatch kondisi mulus, layar jernih, sensor detak jantung & olahraga akurat, tahan air untuk berenang. Bonus 2 strap cadangan + kabel charger magnetik.',
        'Electronics', 'good', 2200000::numeric,
        'Medan Kota', 3.5912, 98.6780,
        'Jam Tangan Analog atau Sepatu Lari',
        ARRAY['Fashion', 'Sports'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-watch-series-4-gold/1.webp',
          'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-watch-series-4-gold/2.webp',
          'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-watch-series-4-gold/3.webp'
        ]
      ),
      -- 13. Nike Air Jordan 1 Red & Black (4 angle)
      (
        'Nike Air Jordan 1 High Red Black Size 42',
        'Sneakers ikonik warna merah hitam (Bred), ukuran EU 42 / 26.5cm. Baru dipakai 3 kali ke mall, outsole masih tebal bersih, insole empuk, lengkap box.',
        'Fashion', 'like_new', 2350000::numeric,
        'Medan Baru', 3.5770, 98.6510,
        'Apple Watch / AirPods atau Tas Ransel',
        ARRAY['Electronics', 'Fashion'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/mens-shoes/nike-air-jordan-1-red-and-black/1.webp',
          'https://cdn.dummyjson.com/product-images/mens-shoes/nike-air-jordan-1-red-and-black/2.webp',
          'https://cdn.dummyjson.com/product-images/mens-shoes/nike-air-jordan-1-red-and-black/3.webp',
          'https://cdn.dummyjson.com/product-images/mens-shoes/nike-air-jordan-1-red-and-black/4.webp'
        ]
      ),
      -- 14. Puma Future Rider Trainers (4 angle)
      (
        'Puma Future Rider Trainers Size 41',
        'Sepatu kasual & lari ringan super empuk dengan busa Federbein khas Puma. Ukuran EU 41, warna cerah kekinian, baru dicuci bersih siap pakai.',
        'Fashion', 'good', 950000::numeric,
        'Medan Johor', 3.5390, 98.6705,
        'Kacamata Hitam / Peralatan Olahraga',
        ARRAY['Fashion', 'Sports'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/mens-shoes/puma-future-rider-trainers/1.webp',
          'https://cdn.dummyjson.com/product-images/mens-shoes/puma-future-rider-trainers/2.webp',
          'https://cdn.dummyjson.com/product-images/mens-shoes/puma-future-rider-trainers/3.webp',
          'https://cdn.dummyjson.com/product-images/mens-shoes/puma-future-rider-trainers/4.webp'
        ]
      ),
      -- 15. Sports Sneakers Off White Red (4 angle)
      (
        'Sneakers Olahraga Off-White Red Size 43',
        'Sepatu olahraga breathable dengan sol anti-slip. Cocok untuk jogging pagi di USU atau nge-gym. Kondisi 90% terawat, tidak ada sobek atau lem lepas.',
        'Sports', 'good', 850000::numeric,
        'Padang Bulan, Medan', 3.5565, 98.6518,
        'Sarung Tangan Baseball / Blender / Aksesoris HP',
        ARRAY['Sports', 'Home & Garden'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/mens-shoes/sports-sneakers-off-white-red/1.webp',
          'https://cdn.dummyjson.com/product-images/mens-shoes/sports-sneakers-off-white-red/2.webp',
          'https://cdn.dummyjson.com/product-images/mens-shoes/sports-sneakers-off-white-red/3.webp',
          'https://cdn.dummyjson.com/product-images/mens-shoes/sports-sneakers-off-white-red/4.webp'
        ]
      ),
      -- 16. Jam Tangan Kulit Cokelat (3 angle)
      (
        'Jam Tangan Klasik Strap Kulit Cokelat',
        'Jam tangan analog desain minimalis elegan, strap kulit cokelat lembut nyaman di pergelangan, kaca mineral bening tanpa gores, baterai baru diganti.',
        'Fashion', 'like_new', 650000::numeric,
        'Sunggal, Medan', 3.5810, 98.6225,
        'Kacamata atau Pot Tanaman Dekorasi',
        ARRAY['Fashion', 'Home & Garden'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/mens-watches/brown-leather-belt-watch/1.webp',
          'https://cdn.dummyjson.com/product-images/mens-watches/brown-leather-belt-watch/2.webp',
          'https://cdn.dummyjson.com/product-images/mens-watches/brown-leather-belt-watch/3.webp'
        ]
      ),
      -- 17. Longines Master Collection Watch (3 angle)
      (
        'Jam Tangan Koleksi Longines Master Automatic',
        'Jam tangan mekanik otomatis tampilan dress watch mewah, dial tekstur klasik dengan indikator tanggal. Kondisi kolektor terawat rapi di watch box.',
        'Collectibles', 'like_new', 12500000::numeric,
        'Medan Kota', 3.5950, 98.6712,
        'MacBook Pro atau iPhone 13 Pro',
        ARRAY['Electronics', 'Collectibles'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/mens-watches/longines-master-collection/1.webp',
          'https://cdn.dummyjson.com/product-images/mens-watches/longines-master-collection/2.webp',
          'https://cdn.dummyjson.com/product-images/mens-watches/longines-master-collection/3.webp'
        ]
      ),
      -- 18. White Faux Leather Backpack (3 angle)
      (
        'Tas Ransel Kulit Sintetis Putih Minimalis',
        'Backpack stylish warna putih bersih, muat laptop 14 inci + buku kuliah. Bahan faux leather tahan percikan air, resleting lancar semua, baru dipakai beberapa kali.',
        'Fashion', 'new', 480000::numeric,
        'Medan Selayang', 3.5498, 98.6311,
        'Blender Jus atau Kacamata Hitam',
        ARRAY['Home & Garden', 'Fashion'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/womens-bags/white-faux-leather-backpack/1.webp',
          'https://cdn.dummyjson.com/product-images/womens-bags/white-faux-leather-backpack/2.webp',
          'https://cdn.dummyjson.com/product-images/womens-bags/white-faux-leather-backpack/3.webp'
        ]
      ),
      -- 19. Women Handbag Black (3 angle)
      (
        'Tas Tangan Wanita Elegan Hitam Premium',
        'Handbag hitam serbaguna untuk acara formal maupun kerja. Kompartemen dalam luas bersekat rapi, tali bahu lepas-pasang masih terbungkus plastik.',
        'Fashion', 'like_new', 750000::numeric,
        'Helvetia, Medan', 3.6095, 98.6410,
        'Sneakers Puma atau Jam Tangan',
        ARRAY['Fashion', 'Home & Garden'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/womens-bags/women-handbag-black/1.webp',
          'https://cdn.dummyjson.com/product-images/womens-bags/women-handbag-black/2.webp',
          'https://cdn.dummyjson.com/product-images/womens-bags/women-handbag-black/3.webp'
        ]
      ),
      -- 20. Classic Sunglasses (3 angle)
      (
        'Kacamata Hitam Klasik UV400 Polarized',
        'Lensa polarized anti-silau nyaman dipakai berkendara siang hari di Medan. Frame kokoh ringan, sudah termasuk hardcase dan lap microfiber.',
        'Fashion', 'new', 350000::numeric,
        'Setia Budi, Medan', 3.5655, 98.6420,
        'Pot Tanaman / Buku / Aksesoris Gadget',
        ARRAY['Home & Garden', 'Books', 'Other'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/sunglasses/classic-sun-glasses/1.webp',
          'https://cdn.dummyjson.com/product-images/sunglasses/classic-sun-glasses/2.webp',
          'https://cdn.dummyjson.com/product-images/sunglasses/classic-sun-glasses/3.webp'
        ]
      ),
      -- 21. Baseball Glove (3 angle)
      (
        'Sarung Tangan Baseball / Softball Kulit 12.5"',
        'Glove baseball/softball bahan kulit lentur sudah break-in enak dipakai tangkap bola. Cocok untuk UKM softball kampus atau latihan rutin. Jahitan kuat utuh.',
        'Sports', 'good', 550000::numeric,
        'Padang Bulan, Medan', 3.5608, 98.6575,
        'Sepatu Lari atau Ransel Kuliah',
        ARRAY['Sports', 'Fashion'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/sports-accessories/baseball-glove/1.webp',
          'https://cdn.dummyjson.com/product-images/sports-accessories/baseball-glove/2.webp',
          'https://cdn.dummyjson.com/product-images/sports-accessories/baseball-glove/3.webp'
        ]
      ),
      -- 22. Boxed Blender (4 angle)
      (
        'Blender Serbaguna 1.5L Pisau Stainless Fullset',
        'Blender jus & bumbu 4 tingkat kecepatan, daya hemat 350W, pisau stainless steel tajam anti karat. Masih mulus lengkap dengan dus bawaan, cocok untuk anak kos.',
        'Home & Garden', 'like_new', 450000::numeric,
        'Medan Johor', 3.5355, 98.6725,
        'Tas Ransel atau Kacamata Hitam',
        ARRAY['Fashion', 'Home & Garden'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/kitchen-accessories/boxed-blender/1.webp',
          'https://cdn.dummyjson.com/product-images/kitchen-accessories/boxed-blender/2.webp',
          'https://cdn.dummyjson.com/product-images/kitchen-accessories/boxed-blender/3.webp',
          'https://cdn.dummyjson.com/product-images/kitchen-accessories/boxed-blender/4.webp'
        ]
      ),
      -- 23. Microwave Oven (4 angle)
      (
        'Microwave Oven Digital 20L Hemat Listrik',
        'Microwave 20 liter dengan fitur defrost dan timer digital, piring putar kaca utuh, bagian dalam bersih terawat. Sangat praktis untuk menghangatkan makanan di kos/rumah.',
        'Home & Garden', 'good', 1250000::numeric,
        'Medan Baru', 3.5733, 98.6540,
        'AirPods / HP Android cadangan',
        ARRAY['Electronics', 'Home & Garden'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/kitchen-accessories/microwave-oven/1.webp',
          'https://cdn.dummyjson.com/product-images/kitchen-accessories/microwave-oven/2.webp',
          'https://cdn.dummyjson.com/product-images/kitchen-accessories/microwave-oven/3.webp',
          'https://cdn.dummyjson.com/product-images/kitchen-accessories/microwave-oven/4.webp'
        ]
      ),
      -- 24. Kursi Kerja Ergonomis + Pot Estetik (Kursi Kerja 3 angle)
      (
        'Kursi Kerja Eksekutif Ergonomis Sandaran Nyaman',
        'Kursi kerja desain modern ergonomis dengan dudukan empuk dan kaki kokoh. Cocok untuk setup meja belajar/coding di kamar. Kondisi mulus tanpa sobek.',
        'Home & Garden', 'like_new', 1650000::numeric,
        'Medan Selayang', 3.5515, 98.6295,
        'HP Cadangan / Sneakers Air Jordan',
        ARRAY['Electronics', 'Fashion'],
        ARRAY[
          'https://cdn.dummyjson.com/product-images/furniture/knoll-saarinen-executive-conference-chair/1.webp',
          'https://cdn.dummyjson.com/product-images/furniture/knoll-saarinen-executive-conference-chair/2.webp',
          'https://cdn.dummyjson.com/product-images/furniture/knoll-saarinen-executive-conference-chair/3.webp'
        ]
      )
    ) AS t(
      title, description, category_name, condition, estimated_value,
      location_city, location_lat, location_lon, wants_description,
      want_categories, image_urls
    )
  LOOP
    -- Bagi rata (round-robin) ke semua akun yang sudah ada
    v_owner := v_users[(v_idx % v_user_count) + 1];
    v_idx := v_idx + 1;

    -- Skip jika item dengan judul sama sudah pernah dimasukkan untuk akun ini
    IF EXISTS (
      SELECT 1 FROM public.items
      WHERE user_id = v_owner AND title = v_rec.title
    ) THEN
      CONTINUE;
    END IF;

    -- Cari category_id dari tabel categories
    SELECT id INTO v_cat_id
    FROM public.categories
    WHERE name = v_rec.category_name
    LIMIT 1;

    IF v_cat_id IS NULL THEN
      SELECT id INTO v_cat_id FROM public.categories ORDER BY id ASC LIMIT 1;
    END IF;

    -- Insert item baru (status = 'available', currency = 'IDR')
    INSERT INTO public.items (
      user_id, category_id, title, description, condition,
      estimated_value, currency, location_city, location_lat, location_lon,
      wants_description, status
    ) VALUES (
      v_owner, v_cat_id, v_rec.title, v_rec.description, v_rec.condition,
      v_rec.estimated_value, 'IDR', v_rec.location_city, v_rec.location_lat, v_rec.location_lon,
      v_rec.wants_description, 'available'
    )
    RETURNING id INTO v_item_id;

    -- Insert semua foto multi-angle dengan display_order 0, 1, 2, ...
    v_order := 0;
    FOREACH v_img IN ARRAY v_rec.image_urls LOOP
      INSERT INTO public.item_images (item_id, image_url, display_order)
      VALUES (v_item_id, v_img, v_order);
      v_order := v_order + 1;
    END LOOP;

    -- Insert kategori yang diinginkan (item_wants)
    FOREACH v_img IN ARRAY v_rec.want_categories LOOP
      SELECT id INTO v_want_cat_id FROM public.categories WHERE name = v_img LIMIT 1;
      IF v_want_cat_id IS NOT NULL THEN
        INSERT INTO public.item_wants (item_id, category_id)
        VALUES (v_item_id, v_want_cat_id);
      END IF;
    END LOOP;
  END LOOP;

  RAISE NOTICE 'Selesai! Berhasil membagikan hingga 24 barang multi-angle ke % akun aktif.', v_user_count;
END $$;

-- Cek ringkasan hasil jumlah barang per akun:
SELECT u.name AS pemilik, COUNT(i.id) AS total_barang
FROM public.users u
LEFT JOIN public.items i ON i.user_id = u.id
GROUP BY u.id, u.name
ORDER BY u.name;
