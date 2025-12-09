JTDX Telepítés Raspberry Pi OS-re

Ez a leírás bemutatja, hogyan lehet a Raspberry Pi OS-re fordított JTDX-et telepíteni a mellékelt `install_jtdx_rpi.sh` szkript és a `jtdx-rpi.tar.gz` csomag segítségével.

---

### 1. Előkészületek
1. Győződj meg róla, hogy a `jtdx-rpi.tar.gz` és az `install_jtdx_rpi.sh` ugyanabban a könyvtárban van.
2. Nyiss egy terminált a Raspberry Pi-n.
3. Győződj meg arról, hogy a szkript futtatható:

```bash
chmod +x install_jtdx_rpi.sh
```

---

### 2. Telepítés
A telepítést **root-ként** kell végrehajtani, mivel a fájlok `/usr/local/bin` és `/usr/local/share/jtdx` helyekre kerülnek.

```bash
sudo ./install_jtdx_rpi.sh <felhasználó>
```

- `<felhasználó>` helyére a telepítést használó felhasználó nevét írd, például `janos`.

A szkript elvégzi a következőket:
1. Kibontja a `jtdx-rpi.tar.gz` csomagot a megfelelő helyekre:
   - Futtatható fájlok: `/usr/local/bin/jtdx` és `/usr/local/bin/jtdxjt9`
   - Hívójel adatfájlok: `/usr/local/share/jtdx/ALLCALL7.TXT`, `CALL3.TXT`, stb.
2. Hozzáadja a felhasználót a `dialout` csoporthoz az USB CAT eszközök kezeléséhez.
3. Létrehozza a GUI indítót az asztalon: `~/.local/share/applications/jtdx.desktop`

---

### 3. Ellenőrzés
1. Ellenőrizd a telepített futtathatókat:

```bash
ls -l /usr/local/bin/jtdx*
```

2. Ellenőrizd az adatfájlokat:

```bash
ls -l /usr/local/share/jtdx
```

3. Indítsd el a programot terminálból:

```bash
jtdxjt9
```

vagy a GUI indítót:

```bash
jtdx
```

---

### 4. Tippek
- Ha a felhasználót most adtad a `dialout` csoporthoz, **lépj ki és vissza** a változtatás érvényesítéséhez.
- A hívójel adatfájlok frissítésekor egyszerűen másold újra a `contrib/CallDB/*.TXT` fájlokat `/usr/local/share/jtdx`-be.
- A szkript és a tar.gz csomag kombinációjával a JTDX gyorsan telepíthető más Raspberry Pi OS gépekre is.

