# Goldwerk Pris K. – Website

Statische Website für www.pris-k.ch, gebaut für GitHub Pages. Kein Baukasten, keine Datenbank: nur HTML, CSS und ein kleines Script.

## Ordner

| Datei / Ordner | Inhalt |
|---|---|
| `index.html` | Startseite (Video/Bild oben, Hinweis neue Öffnungszeiten, Vorstellung, Galerie) |
| `neues.html` | Neue Schmuckstücke (Galerie) |
| `oeffnungszeiten.html` | Öffnungszeiten (heutiger Tag wird automatisch hervorgehoben) |
| `ueber-mich.html` | Über Prisca Steiner |
| `kontakt.html` | Adresse, Mail, Telefon |
| `style.css` | Gesamtes Design. Farben oben unter `:root` |
| `script.js` | Mobile-Menü, Galerie-Grossansicht, „heute“-Markierung |
| `images/` | Alle Bilder |
| `videos/` | Kurze Clips (z.B. `hero.mp4`) |
| `fonts/` | Schriften, lokal gehostet (keine Google-Verbindung nötig) |
| `CNAME` | Domain für GitHub Pages |

## 1. Bilder holen (einmalig)

Die Bilder liegen noch bei Wix. Im Website-Ordner ausführen:

- Windows: `powershell -ExecutionPolicy Bypass -File bilder-herunterladen.ps1`
- Mac/Linux: `bash bilder-herunterladen.sh`

Das lädt alle 26 Bilder (max. 1600 px, ca. 200–400 KB) nach `images/`. **Vor dem Kündigen von Wix machen.**
Danach können die beiden Scripts gelöscht werden.

## 2. Video einbauen

Die Startseite zeigt `videos/hero.mp4` als stummen Loop. Fehlt die Datei, erscheint stattdessen `images/hero.jpg`.

Clip komprimieren (ffmpeg), ergibt meist 2–8 MB:

```
ffmpeg -i original.mov -an -vf "scale=1920:-2" -c:v libx264 -crf 26 -preset slow -movflags +faststart videos/hero.mp4
```

`-an` entfernt den Ton (der Loop ist sowieso stumm). Weitere Clips können auf anderen Seiten genauso eingebaut werden, z.B.:

```html
<video autoplay muted loop playsinline poster="images/xyz.jpg">
  <source src="videos/xyz.mp4" type="video/mp4">
</video>
```

## 3. Auf GitHub Pages stellen

1. Neues Repository auf GitHub erstellen (z.B. `pris-k-website`).
2. Alle Dateien dieses Ordners hochladen („Add file → Upload files“ oder per Git).
3. Repository → Settings → Pages → Source: „Deploy from a branch“, Branch `main`, Ordner `/ (root)`.
4. Unter „Custom domain“ `www.pris-k.ch` eintragen. Nach der DNS-Umstellung „Enforce HTTPS“ aktivieren.

## 4. DNS umstellen (beim Domain-Anbieter)

**Nur die Website-Einträge ändern. MX-Einträge (E-Mail für mail@pris-k.ch) nicht anfassen!**

| Typ | Name | Wert |
|---|---|---|
| CNAME | www | `<github-benutzername>.github.io` |
| A | @ (pris-k.ch) | 185.199.108.153 |
| A | @ | 185.199.109.153 |
| A | @ | 185.199.110.153 |
| A | @ | 185.199.111.153 |

Bisherige A/CNAME-Einträge, die auf Wix zeigen, löschen. Die Umstellung dauert ein paar Minuten bis einige Stunden.

Die alten Adressen (`/neues`, `/kontakt`, `/oeffnungszeiten`, `/ueber-mich`) funktionieren weiterhin, GitHub Pages findet die `.html`-Datei automatisch.

## Alltägliche Änderungen

- **Öffnungszeiten:** in `oeffnungszeiten.html` die Tabelle anpassen, und auf der Startseite den Hinweis-Block (oder ihn löschen).
- **Neues Schmuckstück:** Bild nach `images/` legen, in `neues.html` eine `<button>`-Zeile der Galerie kopieren und den Dateinamen ändern.
- **Menü / Fusszeile:** stehen in jeder HTML-Datei oben bzw. unten und müssen bei Änderungen in allen fünf Dateien angepasst werden.

Nach dem Hochladen auf GitHub ist die Änderung nach ca. 1 Minute online.
