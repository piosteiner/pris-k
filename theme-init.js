// Light or dark: Auto (the device's setting) unless someone chose Hell or Dunkel with the button (.theme-btn), kept
// as 'preferred-theme' like the other piogino.ch sites. Loaded in <head> of every page and the CMS so the chosen
// theme is there before the first paint (a file, not an inline script, for the CSP). The CSS: style.css,
// admin/admin.css (:root[data-theme] and prefers-color-scheme).
(function () {
  var KEY = 'preferred-theme';
  var LABEL = { system: 'Auto', light: 'Hell', dark: 'Dunkel' };
  var NEXT = { system: 'light', light: 'dark', dark: 'system' };
  var read = function () { try { var t = localStorage.getItem(KEY); return t === 'light' || t === 'dark' ? t : 'system'; } catch (e) { return 'system'; } };
  var apply = function (t) {
    if (t === 'system') delete document.documentElement.dataset.theme;
    else document.documentElement.dataset.theme = t;
  };
  apply(read());

  var sync = function (btn, t) {
    btn.dataset.mode = t;
    var label = btn.querySelector('.theme-label');
    if (label) label.textContent = LABEL[t]; else btn.textContent = LABEL[t];
    btn.title = 'Darstellung: ' + LABEL[t] + (t === 'system' ? ' (wie das Gerät)' : '') + ' – antippen zum Wechseln';
    btn.setAttribute('aria-label', btn.title);
  };
  var bind = function () {
    var buttons = document.querySelectorAll('.theme-btn');
    for (var i = 0; i < buttons.length; i++) {
      var btn = buttons[i];
      sync(btn, read());
      btn.addEventListener('click', function () {
        var t = NEXT[read()];
        try { if (t === 'system') localStorage.removeItem(KEY); else localStorage.setItem(KEY, t); } catch (e) { /* private mode */ }
        apply(t);
        for (var j = 0; j < buttons.length; j++) sync(buttons[j], t);
      });
    }
  };
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', bind); else bind();
})();
