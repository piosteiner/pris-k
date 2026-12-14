// Goldwerk Pris K.: mobile menu, today in the opening hours, the gallery lightbox. The pages come from the server
// (server/src/render.js); the band at the top is set in the CMS.

// Mobile Navigation
const toggle = document.querySelector(".nav-toggle");
const nav = document.querySelector(".nav");
if (toggle && nav) {
  toggle.addEventListener("click", () => {
    const open = nav.classList.toggle("open");
    toggle.setAttribute("aria-expanded", open);
  });
}

// Das Video auf der Startseite (unter der Werkstatt): steht still, wenn das Gerät weniger Bewegung wünscht
const atelierVideo = document.querySelector("video.atelier-video");
if (atelierVideo) {
  const calm = matchMedia("(prefers-reduced-motion: reduce)");
  const apply = () => { if (calm.matches) atelierVideo.pause(); else atelierVideo.play().catch(() => {}); };
  apply();
  calm.addEventListener("change", apply);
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
    img.src = src.dataset.full || src.currentSrc || src.src;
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
