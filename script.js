// Hinweis-Banner auf allen Seiten. Sobald die neue Website online ist: diesen Block löschen.
const siteHeader = document.querySelector(".site-header");
if (siteHeader) {
  const banner = document.createElement("div");
  banner.className = "site-banner";
  banner.textContent = "Die neue Website ist im Aufbau. Dies ist eine vorläufige Version.";
  siteHeader.prepend(banner);
}

// Mobile Navigation
const toggle = document.querySelector(".nav-toggle");
const nav = document.querySelector(".nav");
if (toggle && nav) {
  toggle.addEventListener("click", () => {
    const open = nav.classList.toggle("open");
    toggle.setAttribute("aria-expanded", open);
  });
}

// Heutigen Tag in den Öffnungszeiten hervorheben
const today = new Date().getDay(); // 0 = Sonntag
document.querySelectorAll(".hours tr[data-day]").forEach((row) => {
  if (Number(row.dataset.day) === today) row.classList.add("today");
});

// Galerie-Lightbox: Klick auf ein Bild zeigt es gross an
const items = [...document.querySelectorAll(".gallery button")];
if (items.length) {
  const box = document.createElement("div");
  box.className = "lightbox";
  box.setAttribute("role", "dialog");
  box.setAttribute("aria-label", "Bildansicht");
  box.innerHTML =
    '<img alt=""><button class="lb-close" aria-label="Schliessen">&times;</button>' +
    '<button class="lb-prev" aria-label="Vorheriges Bild">&lsaquo;</button>' +
    '<button class="lb-next" aria-label="Nächstes Bild">&rsaquo;</button>';
  document.body.appendChild(box);
  const img = box.querySelector("img");
  let index = 0;

  const show = (i) => {
    index = (i + items.length) % items.length;
    const src = items[index].querySelector("img");
    img.src = src.currentSrc || src.src;
    img.alt = src.alt;
    box.classList.add("open");
  };
  const close = () => box.classList.remove("open");

  items.forEach((btn, i) => btn.addEventListener("click", () => show(i)));
  box.querySelector(".lb-close").addEventListener("click", close);
  box.querySelector(".lb-prev").addEventListener("click", () => show(index - 1));
  box.querySelector(".lb-next").addEventListener("click", () => show(index + 1));
  box.addEventListener("click", (e) => { if (e.target === box) close(); });
  document.addEventListener("keydown", (e) => {
    if (!box.classList.contains("open")) return;
    if (e.key === "Escape") close();
    if (e.key === "ArrowLeft") show(index - 1);
    if (e.key === "ArrowRight") show(index + 1);
  });
}
