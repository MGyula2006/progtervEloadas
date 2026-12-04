# Bubble Sort Visualizer
Godot 4 / GDScript. Importáld a project.godot fájlt, majd F5.

## Használat
Válassz elemszámot (8, 50, 200, 500), bemeneti sorrendet és sebességet. Az Új bemenet gomb alkalmazza a méretet és sorrendet; a Rendezés az aktuális tömböt rendezi. A bemenet és kimenet görgethető. Kék: rendezetlen, sárga: összehasonlítás, piros: csere, zöld: végleges hely. Gyors módban 100 összehasonlításonként frissül a rajz; mérési módban nincs animáció.

## Interfész
`await bubble_sort(input: Array, animate: bool) -> Array`: egész számok tömbjét kapja, növekvően rendezett másolatot ad vissza. A bemenet változatlan. Mellékhatás: a megjelenített tömb és a három számláló frissül. Párhuzamos hívás nem támogatott. A vizualizáció pozitív, 1..n értékű permutációkra készült.

Összehasonlítás: minden szomszédos értékpár vizsgálata. Csere: két elem tényleges felcserélése. Bejárás: külső ciklus egy iterációja. Ezek külön mért műveletek, nem CPU-utasítások. A mérési idő a másolást és számlálást is tartalmazza; az animált idő nem alkalmas algoritmusok összehasonlítására.

## Ellenőrzési példák
| n | rendezett: összehasonlítás / csere | fordított: összehasonlítás / csere |
|---|---|---|
| 8 | 7 / 0 | 28 / 28 |
| 50 | 49 / 0 | 1225 / 1225 |
| 200 | 199 / 0 | 19900 / 19900 |
| 500 | 499 / 0 | 124750 / 124750 |

Elméleti referenciaértékek, nem Godot-futásból származó mérések. Véletlen bemenetnél az eredmény változó. Legjobb Θ(n), átlagos és legrosszabb Θ(n²), egyenletes véletlen permutáció esetén. Rendezési mag O(1) segédmemória; a másolatot készítő felület O(n).

Források: https://en.wikipedia.org/wiki/Bubble_sort ; https://en.wikipedia.org/wiki/Godot_(game_engine) ; https://docs.godotengine.org/en/stable/
