/* BIGNxt site scripts - no dependencies. Progressive enhancement: every page works without JS
   except the programme filters (all cards are visible by default) and form submission. */
(function () {
  "use strict";
  var CFG = window.BIGNXT_CONFIG || {};
  var ROOT = ((document.currentScript && document.currentScript.src) || "").replace(/assets\/js\/main\.js.*$/, "");
  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };
  var safe = function (fn) { try { return fn(); } catch (e) { return null; } };

  /* ---------- mobile nav + mega menu ---------- */
  var toggle = $(".menu-toggle"), nav = $("#site-nav");
  if (toggle && nav) {
    toggle.addEventListener("click", function () {
      var open = nav.classList.toggle("open");
      toggle.setAttribute("aria-expanded", open ? "true" : "false");
      toggle.querySelector(".t").textContent = open ? "Close" : "Menu";
      document.body.style.overflow = open ? "hidden" : "";
    });
  }
  $$(".has-menu > button").forEach(function (btn) {
    var menu = document.getElementById(btn.getAttribute("aria-controls"));
    btn.addEventListener("click", function (e) {
      e.stopPropagation();
      var open = btn.getAttribute("aria-expanded") === "true";
      closeMenus();
      if (!open) { btn.setAttribute("aria-expanded", "true"); menu.classList.add("open"); }
    });
  });
  function closeMenus() {
    $$(".has-menu > button").forEach(function (b) { b.setAttribute("aria-expanded", "false"); });
    $$(".mega").forEach(function (m) { m.classList.remove("open"); });
  }
  document.addEventListener("click", function (e) { if (!e.target.closest(".has-menu")) closeMenus(); });
  document.addEventListener("keydown", function (e) { if (e.key === "Escape") closeMenus(); });

  /* ---------- reveal on scroll ---------- */
  var reduce = window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;
  if ("IntersectionObserver" in window && !reduce) {
    var io = new IntersectionObserver(function (es) {
      es.forEach(function (en) { if (en.isIntersecting) { en.target.classList.add("in"); io.unobserve(en.target); } });
    }, { rootMargin: "0px 0px -8% 0px" });
    $$(".reveal").forEach(function (el) { io.observe(el); });
  } else { $$(".reveal").forEach(function (el) { el.classList.add("in"); }); }

  /* ---------- hero finder -> programmes page ---------- */
  var finder = $("#finder");
  if (finder) {
    finder.addEventListener("submit", function (e) {
      e.preventDefault();
      var p = new URLSearchParams();
      var l = finder.elements.level.value, f = finder.elements.field.value;
      if (l) p.set("level", l);
      if (f) p.set("field", f);
      var q = p.toString();
      window.location.href = ROOT + "programmes/index.html" + (q ? "?" + q : "");
    });
  }

  /* ---------- programme filters ---------- */
  var grid = $("#prog-results");
  if (grid) {
    var cards = $$(".pcard", grid);
    var state = { level: "", field: "", uni: "", q: "", open: false };
    var qs = new URLSearchParams(window.location.search);
    ["level", "field", "uni"].forEach(function (k) { if (qs.get(k)) state[k] = qs.get(k); });
    if (qs.get("q")) state.q = qs.get("q");
    var count = $("#result-count"), empty = $("#empty");
    var search = $("#f-q"), uniSel = $("#f-uni"), openChk = $("#f-open");
    if (search) search.value = state.q;
    if (uniSel) uniSel.value = state.uni;

    var render = function () {
      var shown = 0;
      cards.forEach(function (c) {
        var ok = (!state.level || c.dataset.level === state.level) &&
          (!state.field || (" " + c.dataset.fields + " ").indexOf(" " + state.field + " ") > -1) &&
          (!state.uni || c.dataset.uni === state.uni) &&
          (!state.open || c.dataset.status === "open") &&
          (!state.q || c.dataset.search.indexOf(state.q.toLowerCase()) > -1);
        c.hidden = !ok; if (ok) shown++;
      });
      $$("[data-filter]").forEach(function (b) {
        b.setAttribute("aria-pressed", String((b.dataset.value || "") === state[b.dataset.filter]));
      });
      if (count) count.textContent = shown + (shown === 1 ? " programme" : " programmes");
      if (empty) empty.classList.toggle("show", shown === 0);
      var p = new URLSearchParams();
      ["level", "field", "uni"].forEach(function (k) { if (state[k]) p.set(k, state[k]); });
      if (state.q) p.set("q", state.q);
      safe(function () { history.replaceState(null, "", window.location.pathname + (p.toString() ? "?" + p : "")); });
    };
    $$("[data-filter]").forEach(function (b) {
      b.addEventListener("click", function () { state[b.dataset.filter] = b.dataset.value || ""; render(); });
    });
    if (search) search.addEventListener("input", function () { state.q = search.value.trim(); render(); });
    if (uniSel) uniSel.addEventListener("change", function () { state.uni = uniSel.value; render(); });
    if (openChk) openChk.addEventListener("change", function () { state.open = openChk.checked; render(); });
    var reset = $("#f-reset");
    if (reset) reset.addEventListener("click", function () {
      state = { level: "", field: "", uni: "", q: "", open: false };
      if (search) search.value = ""; if (uniSel) uniSel.value = ""; if (openChk) openChk.checked = false; render();
    });
    render();
  }

  /* ---------- programme sub-nav highlight + sticky apply ---------- */
  var sub = $$(".subnav a");
  if (sub.length && "IntersectionObserver" in window) {
    var map = {};
    sub.forEach(function (a) { map[a.getAttribute("href").slice(1)] = a; });
    var so = new IntersectionObserver(function (es) {
      es.forEach(function (en) {
        if (en.isIntersecting) { sub.forEach(function (a) { a.classList.remove("active"); }); var a = map[en.target.id]; if (a) a.classList.add("active"); }
      });
    }, { rootMargin: "-30% 0px -60% 0px" });
    Object.keys(map).forEach(function (id) { var s = document.getElementById(id); if (s) so.observe(s); });
  }
  var sticky = $(".sticky-apply");
  if (sticky) {
    document.body.classList.add("has-sticky");
    var onScroll = function () { sticky.classList.toggle("show", window.scrollY > 520); };
    window.addEventListener("scroll", onScroll, { passive: true }); onScroll();
    var talk = $("#talk");
    if (talk && "IntersectionObserver" in window) {
      new IntersectionObserver(function (es) { es.forEach(function (en) { sticky.classList.toggle("hide", en.isIntersecting); }); }, { threshold: 0.15 }).observe(talk);
    }
  }

  /* ---------- attribution capture (utm / click ids) ---------- */
  var ATTR_KEYS = ["utm_source", "utm_medium", "utm_campaign", "utm_content", "utm_term", "gclid", "fbclid", "li_fat_id"];
  safe(function () {
    var p = new URLSearchParams(window.location.search), got = {};
    ATTR_KEYS.forEach(function (k) { if (p.get(k)) got[k] = p.get(k); });
    if (Object.keys(got).length) {
      got.landing_page = window.location.pathname; got.referrer = document.referrer || "";
      sessionStorage.setItem("bignxt_attr", JSON.stringify(got));
    } else if (!sessionStorage.getItem("bignxt_attr")) {
      sessionStorage.setItem("bignxt_attr", JSON.stringify({ landing_page: window.location.pathname, referrer: document.referrer || "" }));
    }
  });
  var attr = safe(function () { return JSON.parse(sessionStorage.getItem("bignxt_attr") || "{}"); }) || {};

  /* ---------- lead forms ---------- */
  $$("form.lead").forEach(function (form) {
    var status = $(".form-status", form);
    var pre = form.dataset.programme;
    if (pre && form.elements.programme) { form.elements.programme.value = pre; }
    var fields = ATTR_KEYS.concat(["landing_page", "referrer"]);
    fields.forEach(function (k) {
      var i = document.createElement("input"); i.type = "hidden"; i.name = k; i.value = attr[k] || ""; form.appendChild(i);
    });
    var setErr = function (el, msg) {
      var e = el.parentNode.querySelector(".err");
      if (!e) { e = document.createElement("div"); e.className = "err"; e.setAttribute("role", "alert"); el.parentNode.appendChild(e); }
      e.textContent = msg || ""; el.setAttribute("aria-invalid", msg ? "true" : "false");
    };
    form.addEventListener("submit", function (ev) {
      ev.preventDefault();
      if (form.elements.company && form.elements.company.value) return; // honeypot
      var bad = null;
      $$("[required]", form).forEach(function (el) {
        var v = (el.type === "checkbox") ? el.checked : el.value.trim(), m = "";
        if (!v) m = el.type === "checkbox" ? "Please confirm to continue." : "This field is required.";
        else if (el.type === "email" && !/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(el.value)) m = "Enter a valid email address.";
        else if (el.type === "tel" && el.value.replace(/\D/g, "").length < 7) m = "Enter a valid phone number with country code.";
        setErr(el, m); if (m && !bad) bad = el;
      });
      if (bad) { bad.focus(); return; }
      var data = {}; new FormData(form).forEach(function (v, k) { if (k !== "company") data[k] = v; });
      data.page = window.location.href; data.submitted_at = new Date().toISOString();
      var done = function (msg) { status.textContent = msg; status.classList.add("show"); form.reset(); if (pre && form.elements.programme) form.elements.programme.value = pre; };
      var btn = $("button[type=submit]", form); if (btn) btn.disabled = true;
      if (CFG.formEndpoint) {
        fetch(CFG.formEndpoint, { method: "POST", headers: { "Content-Type": "application/json", "Accept": "application/json" }, body: JSON.stringify(data) })
          .then(function (r) { if (!r.ok) throw new Error("bad"); done("Thank you, " + (data.name || "").split(" ")[0] + ". An admissions advisor will contact you shortly."); track("generate_lead", { programme: data.programme || "" }); })
          .catch(function () { status.textContent = "We could not send your details just now. Please message us on WhatsApp or email " + (CFG.email || "us") + "."; status.classList.add("show"); status.style.background = "#fde2e2"; status.style.color = "#8a0a14"; })
          .then(function () { if (btn) btn.disabled = false; });
      } else {
        /* No form backend configured yet: hand the enquiry to WhatsApp so no lead is lost. */
        var t = "Hello BIGNxt, I'd like to speak to an admissions advisor.%0A" +
          "Name: " + encodeURIComponent(data.name || "") + "%0A" +
          "Programme: " + encodeURIComponent(data.programme || "Not sure yet") + "%0A" +
          "Country: " + encodeURIComponent(data.country || "") + "%0A" +
          "Experience: " + encodeURIComponent(data.experience || "") + "%0A" +
          "Email: " + encodeURIComponent(data.email || "") + "%0A" +
          "Phone: " + encodeURIComponent(data.phone || "");
        track("generate_lead", { programme: data.programme || "", method: "whatsapp" });
        done("Thanks! We are opening WhatsApp with your details so an advisor can reply right away.");
        window.open("https://wa.me/" + (CFG.whatsapp || "") + "?text=" + t, "_blank", "noopener");
        if (btn) btn.disabled = false;
      }
    });
  });

  /* ---------- consent + analytics (loads only after Accept) ---------- */
  var CKEY = "bignxt_consent";
  var banner = $("#cookie");
  function loadAnalytics() {
    if (window.__bgn_loaded) return; window.__bgn_loaded = true;
    window.dataLayer = window.dataLayer || [];
    if (CFG.ga4) {
      var s = document.createElement("script"); s.async = true; s.src = "https://www.googletagmanager.com/gtag/js?id=" + encodeURIComponent(CFG.ga4); document.head.appendChild(s);
      window.gtag = function () { window.dataLayer.push(arguments); };
      window.gtag("js", new Date()); window.gtag("config", CFG.ga4);
    }
    if (CFG.metaPixel) {
      !function (f, b, e, v, n, t, s) { if (f.fbq) return; n = f.fbq = function () { n.callMethod ? n.callMethod.apply(n, arguments) : n.queue.push(arguments); }; if (!f._fbq) f._fbq = n; n.push = n; n.loaded = !0; n.version = "2.0"; n.queue = []; t = b.createElement(e); t.async = !0; t.src = v; s = b.getElementsByTagName(e)[0]; s.parentNode.insertBefore(t, s); }(window, document, "script", "https://connect.facebook.net/en_US/fbevents.js");
      window.fbq("init", CFG.metaPixel); window.fbq("track", "PageView");
    }
  }
  function track(name, params) {
    if (window.gtag) window.gtag("event", name, params || {});
    if (window.fbq && name === "generate_lead") window.fbq("track", "Lead");
  }
  var consent = safe(function () { return localStorage.getItem(CKEY); });
  var hasTrackers = CFG.ga4 || CFG.metaPixel;
  if (consent === "yes") loadAnalytics();
  else if (!consent && hasTrackers && banner) { banner.classList.add("show"); }
  if (banner) {
    $$("[data-consent]", banner).forEach(function (b) {
      b.addEventListener("click", function () {
        safe(function () { localStorage.setItem(CKEY, b.dataset.consent); });
        banner.classList.remove("show"); if (b.dataset.consent === "yes") loadAnalytics();
      });
    });
  }
  $$("a[href^='https://wa.me'], a[href^='tel:']").forEach(function (a) {
    a.addEventListener("click", function () { track("contact_click", { method: a.href.indexOf("wa.me") > -1 ? "whatsapp" : "phone" }); });
  });
})();
