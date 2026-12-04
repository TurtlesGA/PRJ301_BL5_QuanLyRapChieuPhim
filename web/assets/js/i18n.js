(function () {
    'use strict';

    const STORAGE_KEY = 'svc_lang';
    let currentLang = 'vi';
    const dictionaries = {};

    try {
        currentLang = localStorage.getItem(STORAGE_KEY) || 'vi';
    } catch (e) {
        currentLang = 'vi';
    }

    function getContextPath() {
        return typeof window.SVC_CONTEXT_PATH === 'string' ? window.SVC_CONTEXT_PATH : '';
    }

    function getNested(obj, path) {
        if (!obj || !path) return null;
        return path.split('.').reduce((acc, part) => (acc && acc[part] !== undefined ? acc[part] : null), obj);
    }

    async function loadDict(lang) {
        if (dictionaries[lang]) return dictionaries[lang];
        const url = getContextPath() + '/assets/i18n/' + lang + '.json?v=1';
        try {
            const res = await fetch(url);
            if (!res.ok) throw new Error('HTTP ' + res.status);
            dictionaries[lang] = await res.json();
            return dictionaries[lang];
        } catch (err) {
            console.warn('[SVC i18n] Failed to load dictionary:', lang, err);
            return null;
        }
    }

    function translateMovies(lang) {
        const isEn = lang === 'en';
        document.querySelectorAll('.svc-movie-title').forEach(el => {
            const vi = el.getAttribute('data-title-vi');
            const en = el.getAttribute('data-title-en');
            if (vi && en) el.textContent = isEn ? en : vi;
        });
        document.querySelectorAll('.svc-movie-genre').forEach(el => {
            const vi = el.getAttribute('data-genre-vi');
            const en = el.getAttribute('data-genre-en');
            if (vi && en) el.textContent = isEn ? en : vi;
        });
        document.querySelectorAll('.svc-movie-desc').forEach(el => {
            const vi = el.getAttribute('data-desc-vi');
            const en = el.getAttribute('data-desc-en');
            if (vi && en) el.textContent = isEn ? en : vi;
        });
    }

    function applyTranslations(dict, lang) {
        if (!dict) return;
        document.documentElement.setAttribute('lang', lang);

        document.querySelectorAll('[data-i18n]').forEach(el => {
            const val = getNested(dict, el.getAttribute('data-i18n'));
            if (val !== null) el.textContent = val;
        });

        document.querySelectorAll('[data-i18n-placeholder]').forEach(el => {
            const val = getNested(dict, el.getAttribute('data-i18n-placeholder'));
            if (val !== null) el.setAttribute('placeholder', val);
        });

        document.querySelectorAll('[data-i18n-title]').forEach(el => {
            const val = getNested(dict, el.getAttribute('data-i18n-title'));
            if (val !== null) el.setAttribute('title', val);
        });

        translateMovies(lang);
        updateLangButtons(lang);
    }

    function updateLangButtons(lang) {
        document.querySelectorAll('.svc-lang-btn').forEach(btn => {
            const target = btn.getAttribute('data-lang');
            btn.classList.toggle('active', target === lang);
        });
    }

    async function setLanguage(lang) {
        currentLang = lang === 'en' ? 'en' : 'vi';
        try {
            localStorage.setItem(STORAGE_KEY, currentLang);
        } catch (e) {}
        const dict = await loadDict(currentLang);
        applyTranslations(dict, currentLang);
        window.dispatchEvent(new CustomEvent('svc:langChanged', { detail: { lang: currentLang, dict } }));
    }

    document.addEventListener('DOMContentLoaded', () => {
        setLanguage(currentLang);
        document.addEventListener('click', (e) => {
            const btn = e.target.closest('.svc-lang-btn');
            if (!btn) return;
            const targetLang = btn.getAttribute('data-lang');
            if (targetLang && targetLang !== currentLang) {
                setLanguage(targetLang);
            }
        });
    });

    window.SVCI18n = {
        getLang: () => currentLang,
        setLang: setLanguage,
        t: (key, fallback) => {
            const dict = dictionaries[currentLang];
            const val = getNested(dict, key);
            return val !== null ? val : (fallback || key);
        }
    };
})();
