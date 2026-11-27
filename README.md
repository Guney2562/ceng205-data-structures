# CENG 205 – Data Structures and Algorithms (C)

CENG 205 dersi için çalışma depom: konu notları, örnek kodlar ve alıştırmalar.
Her algoritmayı C'de sıfırdan yazmak ve karmaşıklığını analiz etmek hedefim.

## Ortam (Environment)
- Windows 11 + WSL 2 (Ubuntu)
- gcc, make, gdb, valgrind
- VS Code (WSL eklentisi)

## Klasör yapısı
```
NN-konu-adi/
├── README.md     konu notları
├── Makefile      şablondan kopya
├── examples/     örnek kodlar
└── exercises/    alıştırmalar
```

## Derleme ve çalıştırma
Bir konu klasörünün içindeyken:
```bash
make                          # klasördeki tüm .c dosyalarını derle
make run P=examples/swap      # derle ve çalıştır
make valgrind P=examples/swap # bellek hatalarını kontrol et
make clean                    # build/ klasörünü sil
```

## Konular

### Bölüm 1 – C'de bellek

| # | Konu | Durum |
|---|---|---|
| 01 | [Pointer'lar: & ve *, pointer'ın bellekte ne olduğu](01-pointers/) | ⬜ |
| 02 | [Pointer aritmetiği, dizi ile pointer ilişkisi](02-pointer-arithmetic/) | ⬜ |
| 03 | [Fonksiyona pointer geçirme (swap, call by value / reference)](03-pass-by-pointer/) | ⬜ |
| 04 | [Pointer'a pointer (int **)](04-double-pointers/) | ⬜ |
| 05 | [Stack ve heap, malloc, calloc, realloc, free](05-dynamic-memory/) | ⬜ |
| 06 | [Bellek hataları: sızıntı, dangling pointer, buffer overflow, double free](06-memory-errors/) | ⬜ |
| 07 | [struct, typedef, struct'a pointer, -> operatörü, self-referential struct](07-structs/) | ⬜ |
| 08 | [Fonksiyon pointer'ları](08-function-pointers/) | ⬜ |

### Bölüm 2 – Algoritma analizi

| # | Konu | Durum |
|---|---|---|
| 09 | [Zaman ve alan karmaşıklığı, Big-O, Big-Omega, Big-Theta](09-complexity-big-o/) | ⬜ |
| 10 | [Kod parçalarının karmaşıklığını hesaplamak](10-complexity-analysis/) | ⬜ |
| 11 | [Özyineleme, çağrı yığını, recurrence bağıntıları, Master Theorem](11-recursion/) | ⬜ |

### Bölüm 3 – Doğrusal veri yapıları

| # | Konu | Durum |
|---|---|---|
| 12 | [Diziler ve dinamik diziler](12-dynamic-arrays/) | ⬜ |
| 13 | [Bağlı listeler: tek yönlü, çift yönlü, dairesel](13-linked-lists/) | ⬜ |
| 14 | [Yığın (stack) ve uygulamaları: parantez kontrolü, infix-postfix](14-stack/) | ⬜ |
| 15 | [Kuyruk (queue): dizi, dairesel kuyruk, bağlı liste; deque](15-queue/) | ⬜ |

### Bölüm 4 – Arama ve sıralama

| # | Konu | Durum |
|---|---|---|
| 16 | [Doğrusal arama, ikili arama (binary search)](16-searching/) | ⬜ |
| 17 | [Bubble, selection, insertion sort](17-elementary-sorts/) | ⬜ |
| 18 | [Merge sort](18-merge-sort/) | ⬜ |
| 19 | [Quick sort (pivot seçimi, en kötü durum)](19-quick-sort/) | ⬜ |
| 20 | [Heap sort](20-heap-sort/) | ⬜ |
| 21 | [Counting sort ve radix sort](21-counting-radix-sort/) | ⬜ |
| 22 | [Sıralama algoritmalarının karşılaştırılması](22-sorting-comparison/) | ⬜ |

### Bölüm 5 – Hashing

| # | Konu | Durum |
|---|---|---|
| 23 | [Hash fonksiyonları, hash tabloları](23-hash-tables/) | ⬜ |
| 24 | [Çakışma çözümü: chaining, probing, double hashing, rehashing](24-collision-resolution/) | ⬜ |

### Bölüm 6 – Ağaçlar

| # | Konu | Durum |
|---|---|---|
| 25 | [Ağaç terminolojisi, ikili ağaç (binary tree)](25-binary-trees/) | ⬜ |
| 26 | [Dolaşma: preorder, inorder, postorder, level-order](26-tree-traversals/) | ⬜ |
| 27 | [İkili arama ağacı (BST): ekleme, arama, silme](27-binary-search-tree/) | ⬜ |
| 28 | [AVL ağacı ve dönüşler (LL, RR, LR, RL)](28-avl-tree/) | ⬜ |
| 29 | [Red-black ağacı ve B-tree'ye giriş](29-red-black-b-tree/) | ⬜ |
| 30 | [Heap ve öncelik kuyruğu (priority queue)](30-heap-priority-queue/) | ⬜ |
| 31 | [Trie ve Huffman kodlaması](31-trie-huffman/) | ⬜ |

### Bölüm 7 – Graflar

| # | Konu | Durum |
|---|---|---|
| 32 | [Graf terminolojisi, komşuluk matrisi ve listesi](32-graph-representation/) | ⬜ |
| 33 | [BFS ve DFS](33-bfs-dfs/) | ⬜ |
| 34 | [Topolojik sıralama](34-topological-sort/) | ⬜ |
| 35 | [En kısa yol: Dijkstra, Bellman-Ford](35-shortest-paths/) | ⬜ |
| 36 | [Minimum yayılan ağaç: Prim, Kruskal, Union-Find](36-mst-union-find/) | ⬜ |

### Bölüm 8 – Algoritma tasarım teknikleri

| # | Konu | Durum |
|---|---|---|
| 37 | [Böl ve yönet (divide and conquer)](37-divide-and-conquer/) | ⬜ |
| 38 | [Açgözlü (greedy) algoritmalar](38-greedy/) | ⬜ |
| 39 | [Dinamik programlamaya giriş: fibonacci, knapsack, LCS](39-dynamic-programming/) | ⬜ |

Durum: ⬜ başlanmadı · 🟨 devam ediyor · ✅ bitti
