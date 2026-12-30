# KIRANA FARMING LIFE - Prompt Gambar Transparan

Tujuan: membuat aset PNG transparan yang otomatis dipakai game. Game tetap jalan tanpa aset ini (memakai gambar bawaan); aset yang ada akan menggantikan bawaan satu per satu.

## Aturan umum (WAJIB sama untuk semua aset)
- Format PNG **transparan (alpha)**, kanvas persegi 1024x1024, nanti diperkecil otomatis oleh game.
- Sudut pandang sama (3/4 top-down), gaya sama, pencahayaan dari kiri atas.
- Objek di tengah, margin kosong ~10%. **Karakter: kaki tepat di tepi bawah gambar**.
- Tanpa bayangan tanah, tanpa teks, tanpa latar.
- Penting: banyak generator gambar TIDAK menghasilkan transparansi asli. Jika hasilnya berlatar, minta latar **hijau murni #00FF00 polos**, lalu hapus latar dengan remove.bg, Photoshop (Select Subject), atau `rembg` (pip install rembg). Periksa tepinya tidak berpinggiran hijau/putih.
- Jaga konsistensi karakter: pakai gambar referensi KIRANA yang sama di setiap pose (fitur 'image reference' / 'character reference'), dan sebutkan 'same character as reference'.

## Prompt gaya (tempel di AWAL setiap prompt)
```
cute chibi cartoon 2D mobile farming game asset, soft thick outlines, bright pastel colors, glossy Hay Day / Township style shading, clean vector-like look. SINGLE isolated object centered, FULLY TRANSPARENT BACKGROUND (PNG with alpha), no ground, no cast shadow, no text, no frame, no border, consistent 3/4 top-down view, square 1024x1024 canvas with 10% empty margin.
```
Negative prompt: `background, ground, shadow, text, watermark, frame, blurry, realistic, 3d render, extra limbs, cropped`

## Cara memasang
1. Simpan setiap PNG di folder `assets/` dengan **nama persis** seperti tabel di bawah (huruf kecil).
2. Jalankan `python make_sprites_json.py` (membuat `assets/sprites.json`).
3. Unggah ke GitHub Pages / salin ke `www` untuk APK. Aset terbaca saat game dibuka lewat http(s) (bukan file://).

## 1. Karakter (12 file) - SUDAH TERSEDIA: dibuat dari gambarmu, tidak perlu dibuat lagi  - kaki di tepi bawah, ukuran tampil ~96px
Karakter perempuan: gadis kartun imut berhijab pink, topi jerami dengan bunga, kemeja kotak-kotak pink, overall denim biru (sesuai referensi KIRANA). Karakter laki-laki: anak laki-laki kartun, topi jerami, kemeja kotak hijau, overall denim biru.

- `char_girl_idle.png`: the hijab girl character, full body, standing, smiling, thumbs up, same character as reference.
- `char_girl_walk1.png`: the hijab girl character, full body, walking, left foot forward, arms swinging, same character as reference.
- `char_girl_walk2.png`: the hijab girl character, full body, walking, right foot forward, arms swinging opposite, same character as reference.
- `char_girl_plant.png`: the hijab girl character, full body, bending down planting a seed in the soil with a small trowel, same character as reference.
- `char_girl_water.png`: the hijab girl character, full body, tilting a metal watering can, water drops falling, same character as reference.
- `char_girl_harvest.png`: the hijab girl character, full body, holding a basket with fresh vegetables, happy, same character as reference.
- `char_boy_idle.png`: the farmer boy character, full body, standing, smiling, thumbs up, same character as reference.
- `char_boy_walk1.png`: the farmer boy character, full body, walking, left foot forward, arms swinging, same character as reference.
- `char_boy_walk2.png`: the farmer boy character, full body, walking, right foot forward, arms swinging opposite, same character as reference.
- `char_boy_plant.png`: the farmer boy character, full body, bending down planting a seed in the soil with a small trowel, same character as reference.
- `char_boy_water.png`: the farmer boy character, full body, tilting a metal watering can, water drops falling, same character as reference.
- `char_boy_harvest.png`: the farmer boy character, full body, holding a basket with fresh vegetables, happy, same character as reference.

## 2. Tanaman: tahap tumbuh umum (2 file) + tanaman matang (40 file)
Game menampilkan tunas, lalu daun, lalu tanaman matang. Ukuran tampil ~70px di petak.

- `stage_sprout.png`: tiny green sprout with two leaves growing from a small soil mound.
- `stage_growing.png`: young leafy green plant, medium size, no fruit yet.
- `crop_wortel.png`: a ripe carrot plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_bayam.png`: a ripe spinach plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_tomat.png`: a ripe tomato plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_jagung.png`: a ripe corn cob plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_kentang.png`: a ripe potato plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_cabai.png`: a ripe red chili pepper plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_terong.png`: a ripe eggplant plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_stroberi.png`: a ripe strawberry plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_semangka.png`: a ripe watermelon plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_nanas.png`: a ripe pineapple plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_selada.png`: a ripe lettuce plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_bawang.png`: a ripe red onion plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_padi.png`: a ripe rice stalk plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_brokoli.png`: a ripe broccoli plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_timun.png`: a ripe cucumber plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_paprika.png`: a ripe bell pepper plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_labu.png`: a ripe pumpkin plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_matahari.png`: a ripe sunflower plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_teh.png`: a ripe tea bush plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_apel.png`: a ripe apple plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_jeruk.png`: a ripe orange plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_pisang.png`: a ripe banana bunch plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_mawar.png`: a ripe rose plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_anggur.png`: a ripe grapes plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_melon.png`: a ripe melon plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_lavender.png`: a ripe lavender plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_mangga.png`: a ripe mango plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_kopi.png`: a ripe coffee cherries branch plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_alpukat.png`: a ripe avocado plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_kelapa.png`: a ripe coconut plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_bawangputih.png`: a ripe garlic bulbs plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_kubis.png`: a ripe cabbage plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_gandum.png`: a ripe wheat stalks plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_tulip.png`: a ripe tulip plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_jamur.png`: a ripe mushroom plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_tebu.png`: a ripe sugarcane plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_kapas.png`: a ripe cotton plant plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_pepaya.png`: a ripe papaya plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_kakao.png`: a ripe cacao pods plant, full of harvestable produce, growing from a small soil mound, lush leaves.
- `crop_durian.png`: a ripe durian plant, full of harvestable produce, growing from a small soil mound, lush leaves.

## 3. Hewan (8 file)  - ukuran tampil ~36px, tampak samping 3/4, imut

- `animal_ayam.png`: white hen chicken, standing, happy cute face.
- `animal_bebek.png`: yellow duck, standing, happy cute face.
- `animal_sapi.png`: black-and-white dairy cow with a bell, standing, happy cute face.
- `animal_kambing.png`: goat, standing, happy cute face.
- `animal_domba.png`: fluffy white sheep, standing, happy cute face.
- `animal_kelinci.png`: rabbit, standing, happy cute face.
- `animal_babi.png`: pink pig, standing, happy cute face.
- `animal_lebah.png`: cute bee with a small hive, standing, happy cute face.

## 4. Bangunan & pabrik (19 file)
Bangunan tampak 3/4 top-down, atap berwarna, jendela detail.

- `bld_bakery.png`: bakery shop with bread sign.
- `bld_jam.png`: jam factory with strawberry jars.
- `bld_juice.png`: juice factory with fruit barrels.
- `bld_cheese.png`: cheese factory with cheese wheels.
- `bld_coffee.png`: coffee factory with coffee sacks.
- `bld_sugar.png`: sugar factory with sugarcane bundles.
- `bld_honey.png`: honey factory with honey pots.
- `bld_textile.png`: textile factory with fabric rolls.
- `bld_milk.png`: milk factory with milk cans.
- `bld_gudang.png`: wooden storage warehouse.
- `bld_lumbung.png`: red barn (lumbung).
- `bld_greenhouse.png`: glass greenhouse with plants.
- `bld_kincir.png`: wooden windmill.
- `bld_kolam.png`: small fish pond with lily pads and a fish.
- `bld_taman.png`: flower garden bed with colorful flowers.
- `bld_sumur.png`: stone water well with wooden roof.
- `bld_rumah1.png`: small cozy farmhouse.
- `bld_rumah2.png`: bigger farmhouse with red roof and porch.
- `bld_rumah3.png`: large farm mansion with red roof, flowers and a chimney.

## 5. Kendaraan & alat (6 file)  - kendaraan bergerak ke KANAN: gambar menghadap KIRI (game membaliknya)

- `veh_sprinkler.png`: garden water sprinkler spraying water.
- `veh_traktor.png`: red farm tractor, facing left.
- `veh_pemanen.png`: combine harvester machine.
- `veh_gerobak.png`: wooden farm cart with vegetables, facing left.
- `veh_pickup.png`: small blue pickup truck with crates, facing left.
- `veh_truk.png`: big green cargo truck, facing left.

## 6. Dekorasi (9 file)

- `deco_pohon.png`: round leafy tree.
- `deco_bunga.png`: tulip flower patch.
- `deco_lampu.png`: cute hanging lantern lamp post.
- `deco_bangku.png`: wooden park bench.
- `deco_patung.png`: small stone statue.
- `deco_airmancur.png`: stone fountain with water.
- `deco_kolam.png`: small decorative pond.
- `deco_pagar.png`: short wooden fence segment.
- `deco_jalan.png`: dirt path tile.

## Contoh prompt lengkap (karakter, pose menyiram)
```
cute chibi cartoon 2D mobile farming game asset, soft thick outlines, bright pastel colors, glossy Hay Day / Township style shading, clean vector-like look. Full body of the hijab girl farmer, pink hijab, straw hat with flower, pink gingham shirt, blue denim overalls, tilting a metal watering can with water drops falling, same character as reference. SINGLE isolated object centered, FULLY TRANSPARENT BACKGROUND (PNG with alpha), no ground, no cast shadow, no text, no frame, no border, consistent 3/4 top-down view, square 1024x1024 canvas with 10% empty margin. Feet at the very bottom edge of the image.
```

## Contoh prompt lengkap (tanaman, wortel)
```
cute chibi cartoon 2D mobile farming game asset, soft thick outlines, bright pastel colors, glossy Hay Day / Township style shading, clean vector-like look. A ripe carrot plant, orange carrots peeking out of a small soil mound, lush green leaves. SINGLE isolated object centered, FULLY TRANSPARENT BACKGROUND (PNG with alpha), no ground, no cast shadow, no text, no frame, no border, consistent 3/4 top-down view, square 1024x1024 canvas with 10% empty margin.
```

## Urutan pengerjaan yang disarankan (paling terasa dampaknya dulu)
1. `char_girl_*` (6 file), karena karakter terlihat terus.
2. `stage_sprout`, `stage_growing`, dan tanaman level awal: wortel, bayam, tomat, jagung, kentang, cabai.
3. Hewan, lalu bangunan pabrik, kendaraan, dekorasi.
