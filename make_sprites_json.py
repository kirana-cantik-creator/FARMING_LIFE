"""Jalankan setelah menaruh PNG di folder assets/ :  python make_sprites_json.py
Membuat assets/sprites.json berisi daftar nama file PNG. Game otomatis memakai gambar yang ada,
dan tetap memakai gambar bawaan (emoji/kode) untuk yang belum ada."""
import json,os
d=os.path.join(os.path.dirname(os.path.abspath(__file__)),'assets')
names={f[:-4]:1 for f in os.listdir(d) if f.lower().endswith('.png') and not f.startswith('icon-')}
json.dump(names,open(os.path.join(d,'sprites.json'),'w'),indent=1);print(len(names),'sprite terdaftar')
