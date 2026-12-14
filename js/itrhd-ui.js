
(function () {
  'use strict';

  /* ---------------------------------------------------------
     Current year
     --------------------------------------------------------- */
  var yearEl = document.getElementById('year');
  if (yearEl) yearEl.textContent = String(new Date().getFullYear());

  /* ---------------------------------------------------------
     Sticky nav shadow
     --------------------------------------------------------- */
  var nav = document.getElementById('siteNav');
  function onScroll() {
    if (!nav) return;
    nav.classList.toggle('is-stuck', window.scrollY > 8);
  }
  window.addEventListener('scroll', onScroll, { passive: true });
  onScroll();

  /* ---------------------------------------------------------
     Mobile drawer
     --------------------------------------------------------- */
  var toggle = document.getElementById('navToggle');
  var panel = document.getElementById('navPanel');
  var scrim = document.getElementById('navScrim');
  var mqDesktop = window.matchMedia('(min-width: 1140px)');

  var lockedScrollY = 0;

  function openDrawer() {
    if (!panel || !toggle) return;
    lockedScrollY = window.scrollY || window.pageYOffset || 0;
    document.body.style.top = (-lockedScrollY) + 'px';
    document.body.classList.add('is-locked');
    panel.classList.add('is-open');
    toggle.setAttribute('aria-expanded', 'true');
    toggle.setAttribute('aria-label', 'Close menu');
    if (scrim) { scrim.hidden = false; requestAnimationFrame(function () { scrim.classList.add('is-open'); }); }
  }

  function closeDrawer() {
    if (!panel || !toggle) return;
    panel.classList.remove('is-open');
    toggle.setAttribute('aria-expanded', 'false');
    toggle.setAttribute('aria-label', 'Open menu');
    document.body.classList.remove('is-locked');
    document.body.style.top = '';
    window.scrollTo(0, lockedScrollY);
    if (scrim) {
      scrim.classList.remove('is-open');
      window.setTimeout(function () { scrim.hidden = true; }, 320);
    }
  }

  if (toggle && panel) {
    toggle.addEventListener('click', function () {
      if (panel.classList.contains('is-open')) closeDrawer();
      else openDrawer();
    });
  }
  if (scrim) scrim.addEventListener('click', closeDrawer);

  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
      closeDrawer();
      closeAllDrops();
    }
  });

  function handleViewportChange(e) {
    if (e.matches) closeDrawer();
  }
  if (typeof mqDesktop.addEventListener === 'function') {
    mqDesktop.addEventListener('change', handleViewportChange);
  } else if (typeof mqDesktop.addListener === 'function') {
    mqDesktop.addListener(handleViewportChange);
  }

  /* ---------------------------------------------------------
     Dropdowns - hover on desktop (CSS), tap on mobile
     --------------------------------------------------------- */
  var drops = Array.prototype.slice.call(document.querySelectorAll('.has-drop'));

  function closeAllDrops(except) {
    drops.forEach(function (d) {
      if (d !== except) d.classList.remove('is-open');
    });
  }

  drops.forEach(function (item) {
    var trigger = item.querySelector('[data-drop]');
    if (!trigger) return;
    trigger.addEventListener('click', function (e) {
      if (mqDesktop.matches) return;   // desktop uses hover
      e.preventDefault();
      var willOpen = !item.classList.contains('is-open');
      closeAllDrops(item);
      item.classList.toggle('is-open', willOpen);
    });
  });

  document.addEventListener('click', function (e) {
    if (!e.target.closest('.has-drop')) closeAllDrops();
  });

  /* ---------------------------------------------------------
     Hero slider
     --------------------------------------------------------- */
  var slides = Array.prototype.slice.call(document.querySelectorAll('.hero__slide'));
  var dots = Array.prototype.slice.call(document.querySelectorAll('.hero__dot'));
  var prevBtn = document.getElementById('heroPrev');
  var nextBtn = document.getElementById('heroNext');
  var hero = document.getElementById('hero');
  var index = 0;
  var timer = null;
  var DELAY = 6500;

  function show(i) {
    if (!slides.length) return;
    index = (i + slides.length) % slides.length;
    slides.forEach(function (s, n) { s.classList.toggle('is-active', n === index); });
    dots.forEach(function (d, n) {
      var active = n === index;
      d.classList.toggle('is-active', active);
      d.setAttribute('aria-selected', active ? 'true' : 'false');
    });
  }

  function next() { show(index + 1); }
  function prev() { show(index - 1); }

  function start() {
    stop();
    if (slides.length < 2) return;
    timer = window.setInterval(next, DELAY);
  }
  function stop() {
    if (timer) { window.clearInterval(timer); timer = null; }
  }
  function restart() { start(); }

  if (nextBtn) nextBtn.addEventListener('click', function () { next(); restart(); });
  if (prevBtn) prevBtn.addEventListener('click', function () { prev(); restart(); });
  dots.forEach(function (d, n) {
    d.addEventListener('click', function () { show(n); restart(); });
  });

  if (hero) {
    hero.addEventListener('mouseenter', stop);
    hero.addEventListener('mouseleave', start);
    hero.addEventListener('focusin', stop);
    hero.addEventListener('focusout', start);
  }

  document.addEventListener('visibilitychange', function () {
    if (document.hidden) stop();
    else start();
  });

  /* Keyboard arrows while hero is focused */
  if (hero) {
    hero.addEventListener('keydown', function (e) {
      if (e.key === 'ArrowRight') { next(); restart(); }
      if (e.key === 'ArrowLeft') { prev(); restart(); }
    });
  }

  show(0);
  start();

  /* ---------------------------------------------------------
     Scroll reveal
     --------------------------------------------------------- */
  var revealEls = Array.prototype.slice.call(document.querySelectorAll('.reveal'));

  if ('IntersectionObserver' in window && revealEls.length) {
    var io = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-visible');
          io.unobserve(entry.target);
        }
      });
    }, { threshold: 0.12, rootMargin: '0px 0px -8% 0px' });

    revealEls.forEach(function (el) { io.observe(el); });
  } else {
    revealEls.forEach(function (el) { el.classList.add('is-visible'); });
  }

})();

/* Mark the current page in the main nav */
(function () {
  var file = (location.pathname.split('/').pop() || 'index.asp').toLowerCase();
  if (file === '') file = 'index.asp';
  var links = document.querySelectorAll('.nav__menu > li > a.nav__link[href]');
  for (var i = 0; i < links.length; i++) {
    var h = (links[i].getAttribute('href') || '').split('?')[0].toLowerCase();
    if (h === file) { links[i].setAttribute('aria-current', 'page'); links[i].classList.add('is-current'); }
  }
})();

/* Modal: [data-modal-open="id"] opens, [data-modal-close] / Esc / backdrop closes.
   A modal with data-autoshow opens on every page load. */
(function () {
  var lastFocus = null;
  function open(m) {
    if (!m) return;
    lastFocus = document.activeElement;
    m.hidden = false;
    void m.offsetWidth;
    m.classList.add('is-open');
    document.body.classList.add('modal-open');
    var c = m.querySelector('[data-modal-close]'); if (c) c.focus();
  }
  function close(m) {
    if (!m) return;
    m.classList.remove('is-open');
    document.body.classList.remove('modal-open');
    setTimeout(function () { m.hidden = true; }, 260);
    if (lastFocus && lastFocus.focus) lastFocus.focus();
  }
  document.addEventListener('click', function (e) {
    var o = e.target.closest('[data-modal-open]');
    if (o) { e.preventDefault(); open(document.getElementById(o.getAttribute('data-modal-open'))); return; }
    var c = e.target.closest('[data-modal-close]');
    if (c) { close(c.closest('.modal')); return; }
    if (e.target.classList && e.target.classList.contains('modal')) close(e.target);
  });
  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') close(document.querySelector('.modal.is-open'));
    if (e.key === 'Tab' && document.querySelector('.modal.is-open')) {
      e.preventDefault();
      document.querySelector('.modal.is-open [data-modal-close]').focus();
    }
  });
  var auto = document.querySelector('.modal[data-autoshow]');
  if (auto) setTimeout(function () { open(auto); }, 500);
})();

/* Tabs: [data-tabs] > .tabs__list [role=tab] + .tabs__panel [role=tabpanel].
   Without JS every panel stays visible. Supports #panel-id deep links, arrow keys, Home/End. */
(function () {
  var groups = document.querySelectorAll('[data-tabs]');
  Array.prototype.forEach.call(groups, function (g) {
    var tabs = Array.prototype.slice.call(g.querySelectorAll('[role="tab"]'));
    if (!tabs.length) return;
    function show(tab, focus) {
      tabs.forEach(function (t) {
        var on = t === tab;
        t.setAttribute('aria-selected', on ? 'true' : 'false');
        t.tabIndex = on ? 0 : -1;
        var p = document.getElementById(t.getAttribute('aria-controls'));
        if (p) p.hidden = !on;
      });
      if (focus) tab.focus();
    }
    tabs.forEach(function (t, i) {
      t.addEventListener('click', function () { show(t); });
      t.addEventListener('keydown', function (e) {
        var n = null;
        if (e.key === 'ArrowRight') n = tabs[(i + 1) % tabs.length];
        else if (e.key === 'ArrowLeft') n = tabs[(i - 1 + tabs.length) % tabs.length];
        else if (e.key === 'Home') n = tabs[0];
        else if (e.key === 'End') n = tabs[tabs.length - 1];
        if (n) { e.preventDefault(); show(n, true); }
      });
    });
    var start = tabs[0];
    var h = (location.hash || '').slice(1);
    if (h) tabs.forEach(function (t) { if (t.getAttribute('aria-controls') === h) start = t; });
    show(start);
    window.addEventListener('hashchange', function () {
      var id = (location.hash || '').slice(1);
      tabs.forEach(function (t) { if (t.getAttribute('aria-controls') === id) show(t); });
    });
  });
})();

/* Person card monograms */
Array.prototype.forEach.call(document.querySelectorAll('.person'), function (card) {
  var name = card.querySelector('h2, h3').textContent.split(',')[0].replace(/\([^)]*\)/g, '').replace(/^\s*(Sh|Shri|Mr|Ms|Dr)\.?\s+/i, '');
  var words = name.trim().split(/\s+/);
  var mono = document.createElement('div');
  mono.className = 'person__mono';
  mono.setAttribute('aria-hidden', 'true');
  mono.textContent = card.getAttribute('data-mono') || words[0].charAt(0) + (words.length > 1 ? words[words.length - 1].charAt(0) : '');
  card.insertBefore(mono, card.firstChild);
});
