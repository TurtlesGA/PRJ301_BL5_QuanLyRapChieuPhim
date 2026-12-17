(function () {
    'use strict';

    const STORAGE_KEY = 'svc_lang';
    const DICT_CACHE_PREFIX = 'svc_i18n_v27_';
    let currentLang = 'vi';
    const dictionaries = {};

    try {
        currentLang = localStorage.getItem(STORAGE_KEY) === 'en' ? 'en' : 'vi';
        const cached = localStorage.getItem(DICT_CACHE_PREFIX + currentLang);
        if (cached) {
            dictionaries[currentLang] = JSON.parse(cached);
        }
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
        const url = getContextPath() + '/assets/i18n/' + lang + '.json?v=27';
        try {
            const res = await fetch(url);
            if (!res.ok) throw new Error('HTTP ' + res.status);
            dictionaries[lang] = await res.json();
            try {
                localStorage.setItem(DICT_CACHE_PREFIX + lang, JSON.stringify(dictionaries[lang]));
            } catch (e) {}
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
        document.querySelectorAll('.svc-bilingual-msg').forEach(el => {
            const vi = el.getAttribute('data-msg-vi');
            const en = el.getAttribute('data-msg-en');
            if (vi && en) el.textContent = isEn ? en : vi;
        });
        document.querySelectorAll('.svc-room-name').forEach(el => {
            let vi = el.getAttribute('data-room-vi');
            if (!vi) {
                vi = (el.textContent || '').trim();
                if (vi) el.setAttribute('data-room-vi', vi);
            }
            if (!vi) return;
            if (isEn) {
                const norm = typeof vi.normalize === 'function' ? vi.normalize('NFC') : vi;
                el.textContent = norm
                    .replace(/Qu\u1ea7y B\u1eafp N\u01b0\u1edbc SVC/gi, 'SVC Concession Counter')
                    .replace(/Ph\u00f2ng chi\u1ebfu s\u1ed1\s*/gi, 'Screening Room ')
                    .replace(/Ph\u00f2ng\s*/gi, 'Room ');
            } else {
                el.textContent = vi;
            }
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
        document.documentElement.setAttribute('data-svc-lang', currentLang);
        try {
            localStorage.setItem(STORAGE_KEY, currentLang);
            document.cookie = 'svc_lang=' + currentLang + ';path=/;max-age=31536000;SameSite=Lax';
        } catch (e) {}
        document.querySelectorAll('input[name="lang"]').forEach(el => {
            el.value = currentLang;
        });
        if (dictionaries[currentLang]) {
            applyTranslations(dictionaries[currentLang], currentLang);
        } else {
            const dict = await loadDict(currentLang);
            applyTranslations(dict, currentLang);
        }
        window.dispatchEvent(new CustomEvent('svc:langChanged', { detail: { lang: currentLang, dict: dictionaries[currentLang] } }));
    }

    document.addEventListener('DOMContentLoaded', () => {
        setLanguage(currentLang);
        document.addEventListener('click', async (e) => {
            const btn = e.target.closest('.svc-lang-btn');
            if (!btn) return;
            const targetLang = btn.getAttribute('data-lang');
            if (targetLang && targetLang !== currentLang) {
                await setLanguage(targetLang);
                if (window.location.pathname.endsWith('/movies')) {
                    const url = new URL(window.location.href);
                    if (url.searchParams.has('q') || url.searchParams.has('lang')) {
                        url.searchParams.set('lang', targetLang);
                        window.location.href = url.toString();
                    }
                }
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
