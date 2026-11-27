# Kopya Kağıdı (Cheat Sheet)

## 🔁 Günlük döngü
1. Kod yaz  →  2. Derle + çalıştır  →  3. valgrind  →  4. Notları güncelle  →  5. Commit + Push

## 📁 Yeni dosya / konu
```bash
code 05-dynamic-memory/examples/malloc_demo.c   # yeni örnek kod
code 05-dynamic-memory/exercises/ex1.c          # yeni alıştırma
./scripts/new-topic.sh 40-extra "Ek konu"        # listede olmayan yeni konu klasörü
```
> Dosyayı KAYDETMEYİ unutma (sekmede ● varsa kaydedilmemiş). File → Auto Save açık olsun.

## 🔨 Derleme (konu klasörünün İÇİNDEYKEN)
```bash
cd 05-dynamic-memory
make                              # tüm .c dosyalarını derle
make run P=examples/malloc_demo   # derle + çalıştır
make list                         # derlenebilecek programlar
make clean                        # build/ klasörünü sil
cd ..                             # depo köküne dön
```

## 🧪 valgrind (bellek kontrolü)
```bash
make valgrind P=examples/malloc_demo
```
| Çıktıda görürsen | Anlamı |
|---|---|
| `All heap blocks were freed` + `0 errors` | ✅ Her şey temiz |
| `definitely lost: N bytes` | free() unutulmuş (memory leak) |
| `Invalid read / Invalid write` | Dizinin dışına taşma (buffer overflow) ya da free edilmiş belleğe erişim |
| `Invalid free` | Aynı belleği iki kez free etme (double free) |
| `Conditional jump ... uninitialised` | Değer atanmamış değişken kullanımı |
| `(dosya.c:12)` | Hatanın olduğu satır |

## 🐞 gdb (hata ayıklayıcı, debugger)
```bash
gdb build/examples/malloc_demo
(gdb) break main      # main'de dur (breakpoint)
(gdb) run             # çalıştır
(gdb) next            # sonraki satır (fonksiyona girmeden)
(gdb) step            # sonraki satır (fonksiyonun içine gir)
(gdb) print x         # değişkenin değeri
(gdb) print *p        # pointer'ın gösterdiği değer
(gdb) backtrace       # çağrı yığını (çökünce nerede olduğunu gösterir)
(gdb) quit
```

## ☁️ GitHub'a yükleme — Terminal
```bash
git status                         # ne değişti?
git diff                           # satır satır farklar
git add .                          # hepsini hazırla (staging)
git commit -m "Add merge sort"     # kaydet
git push                           # GitHub'a gönder
git log --oneline                  # geçmiş
```

## ☁️ GitHub'a yükleme — VS Code
`Ctrl+Shift+G` → **Changes** yanındaki `+` → mesaj yaz → **✓ Commit** → **Sync Changes**

## ✍️ Commit mesajı
Kısa, İngilizce, emir kipi: `Add stack push/pop`, `Fix leak in list delete`, `Update notes for AVL`

## ⚠️ Sık hatalar
| Hata | Çözüm |
|---|---|
| `No rule to make target ...` | Dosya kaydedilmemiş ya da adı yanlış, ya da yanlış klasördesin (`pwd` ile bak) |
| `make: *** missing separator` | Makefile'da girinti TAB değil boşluk olmuş |
| `git push` reddedildi (rejected) | Önce `git pull`, sonra tekrar `git push` |
| Commit mesajı yanlış (henüz push edilmediyse) | `git commit --amend -m "doğru mesaj"` |

## 🪟 Windows'tan erişim
- Dosya Gezgini → sol paneldeki `dev` → `\\wsl.localhost\Ubuntu\home\guney\dev`
- Terminalde bulunduğun klasörü Windows'ta aç: `explorer.exe .`

## 📌 Ödev kuralı
Not alınan ödev çözümlerini teslim tarihi geçmeden bu public depoya koyma.