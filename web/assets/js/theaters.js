(function () {
    'use strict';

    const DEFAULT_THEATER_DATA = [
        {
            id: 'hn-times',
            cityVi: 'H\u00e0 N\u1ed9i',
            cityEn: 'Hanoi',
            nameVi: 'SVC Vincom Times City',
            nameEn: 'SVC Vincom Times City',
            addressVi: 'T\u1ea7ng B1, Vincom Mega Mall Times City, 458 Minh Khai, Hai B\u00e0 Tr\u01b0ng, H\u00e0 N\u1ed9i',
            addressEn: 'B1 Floor, Vincom Mega Mall Times City, 458 Minh Khai, Hai Ba Trung, Hanoi',
            fax: '+84 24 3974 9999',
            hotline: '1900 6017',
            lat: 20.9951,
            lng: 105.8679,
            mapQuery: 'Vincom Mega Mall Times City Hanoi',
            images: [
                'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80',
                'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80',
                'https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=80'
            ]
        }
    ];

    function loadTheaterGroups() {
        let items = [];
        const jsonEl = document.getElementById('svcTheatersJson');
        if (jsonEl && jsonEl.textContent && jsonEl.textContent.trim()) {
            try {
                const parsed = JSON.parse(jsonEl.textContent.trim());
                if (Array.isArray(parsed) && parsed.length > 0) {
                    items = parsed;
                }
            } catch (e) {
                items = [];
            }
        }
        if (!items.length) {
            items = DEFAULT_THEATER_DATA;
        }

        const groups = [];
        const byCity = Object.create(null);
        items.forEach(item => {
            const key = (item.cityVi || 'Kh\u00e1c').trim();
            if (!byCity[key]) {
                byCity[key] = {
                    key: key,
                    cityVi: item.cityVi || key,
                    cityEn: item.cityEn || key,
                    branches: []
                };
                groups.push(byCity[key]);
            }
            byCity[key].branches.push(item);
        });
        return groups;
    }

    const CITY_GROUPS = loadTheaterGroups();
    let currentCityKey = CITY_GROUPS.length ? CITY_GROUPS[0].key : '';
    let currentTheater = CITY_GROUPS.length && CITY_GROUPS[0].branches.length
        ? CITY_GROUPS[0].branches[0]
        : DEFAULT_THEATER_DATA[0];
    let slideIndex = 0;
    let slideTimer = null;

    function isEnglish() {
        if (window.SVCI18n && typeof window.SVCI18n.getLang === 'function') {
            return window.SVCI18n.getLang() === 'en';
        }
        return document.documentElement.getAttribute('data-svc-lang') === 'en';
    }

    function getTheaterName(theater) {
        return isEnglish() ? (theater.nameEn || theater.nameVi) : theater.nameVi;
    }

    function getTheaterAddress(theater) {
        return isEnglish() ? (theater.addressEn || theater.addressVi) : theater.addressVi;
    }

    function getCityBranches(cityKey) {
        const group = CITY_GROUPS.find(g => g.key === cityKey);
        return group ? group.branches : [];
    }

    function renderCityGrid() {
        const grid = document.getElementById('svcCityGrid');
        if (!grid || !CITY_GROUPS.length) return;
        grid.innerHTML = '';

        CITY_GROUPS.forEach(group => {
            const btn = document.createElement('button');
            btn.type = 'button';
            btn.className = 'svc-city-btn' + (group.key === currentCityKey ? ' active' : '');
            btn.setAttribute('data-city', group.key);
            btn.textContent = isEnglish() ? (group.cityEn || group.cityVi) : group.cityVi;
            btn.addEventListener('click', () => {
                currentCityKey = group.key;
                grid.querySelectorAll('.svc-city-btn').forEach(b => b.classList.remove('active'));
                btn.classList.add('active');
                const first = group.branches[0];
                if (first) currentTheater = first;
                renderBranches(currentCityKey);
                if (first) selectTheater(first, document.querySelector('.svc-branch-btn'));
            });
            grid.appendChild(btn);
        });
    }

    function renderBranches(cityKey) {
        const container = document.getElementById('svcBranchList');
        if (!container) return;
        const list = getCityBranches(cityKey);
        container.innerHTML = '';

        list.forEach((theater, idx) => {
            const btn = document.createElement('button');
            btn.type = 'button';
            btn.className = 'svc-branch-btn' + (String(theater.id) === String(currentTheater.id) ? ' active' : '');
            btn.textContent = getTheaterName(theater);
            btn.addEventListener('click', () => selectTheater(theater, btn));
            container.appendChild(btn);

            if (idx === 0 && !list.some(t => String(t.id) === String(currentTheater.id))) {
                selectTheater(theater, btn);
            }
        });
    }

    function selectTheater(theater, activeBtn) {
        document.querySelectorAll('.svc-branch-btn').forEach(b => b.classList.remove('active'));
        if (activeBtn) activeBtn.classList.add('active');

        const loader = document.getElementById('svcTheaterLoading');
        if (loader) loader.classList.add('visible');

        setTimeout(() => {
            currentTheater = theater;
            updateShowcase(theater);
            if (loader) loader.classList.remove('visible');
        }, 380);
    }

    function updateTheaterTextOnly(theater) {
        document.getElementById('svcTheaterName').textContent = getTheaterName(theater);
        document.getElementById('svcTheaterAddress').textContent = getTheaterAddress(theater);
        document.getElementById('svcTheaterFax').textContent = theater.fax || '\u2014';
        document.getElementById('svcTheaterHotline').textContent = theater.hotline || '1900 6017';
    }

    function updateShowcase(theater) {
        updateTheaterTextOnly(theater);

        const slidesWrap = document.getElementById('svcTheaterSlides');
        slidesWrap.innerHTML = '';
        const imgs = Array.isArray(theater.images) && theater.images.length
            ? theater.images
            : DEFAULT_THEATER_DATA[0].images;
        imgs.forEach((img, idx) => {
            const div = document.createElement('div');
            div.className = 'svc-theater-slide' + (idx === 0 ? ' active' : '');
            div.style.backgroundImage = "url('" + img + "')";
            slidesWrap.appendChild(div);
        });
        slideIndex = 0;
        startSlider();
    }

    function goToSlide(nextIdx) {
        const slides = Array.from(document.querySelectorAll('#svcTheaterSlides .svc-theater-slide'));
        if (slides.length <= 1) return;
        slideIndex = (nextIdx + slides.length) % slides.length;
        slides.forEach((s, i) => s.classList.toggle('active', i === slideIndex));
    }

    function startSlider() {
        if (slideTimer) clearInterval(slideTimer);
        slideTimer = setInterval(() => goToSlide(slideIndex + 1), 4000);
    }

    document.addEventListener('DOMContentLoaded', () => {
        const grid = document.getElementById('svcCityGrid');
        if (!grid) return;

        renderCityGrid();

        document.getElementById('svcTheaterPrev').addEventListener('click', () => {
            goToSlide(slideIndex - 1);
            startSlider();
        });
        document.getElementById('svcTheaterNext').addEventListener('click', () => {
            goToSlide(slideIndex + 1);
            startSlider();
        });

        const mapModal = document.getElementById('svcMapModal');
        const mapExternal = document.getElementById('svcMapExternalLink');
        let leafletMap = null;
        let leafletMarker = null;

        function renderInteractiveMap(theater) {
            if (typeof L === 'undefined') return;
            const lat = Number(theater.lat) || 21.0285;
            const lng = Number(theater.lng) || 105.8542;
            const title = getTheaterName(theater);
            const addr = getTheaterAddress(theater);

            if (!leafletMap) {
                leafletMap = L.map('svcMapCanvas', {
                    center: [lat, lng],
                    zoom: 16,
                    dragging: true,
                    touchZoom: true,
                    scrollWheelZoom: true,
                    tap: false
                });
                L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                    maxZoom: 19,
                    attribution: '&copy; OpenStreetMap'
                }).addTo(leafletMap);
                leafletMarker = L.marker([lat, lng]).addTo(leafletMap);
            } else {
                leafletMap.setView([lat, lng], 16);
                leafletMarker.setLatLng([lat, lng]);
            }

            leafletMarker.bindPopup('<strong>' + title + '</strong><br>' + addr).openPopup();
            setTimeout(() => {
                if (leafletMap) leafletMap.invalidateSize();
            }, 120);
        }

        document.getElementById('svcViewMapBtn').addEventListener('click', () => {
            const q = encodeURIComponent(currentTheater.mapQuery || getTheaterName(currentTheater));
            document.getElementById('svcMapModalTitle').textContent = getTheaterName(currentTheater);
            mapExternal.href = 'https://www.google.com/maps/search/?api=1&query=' + q;
            mapModal.classList.add('open');
            renderInteractiveMap(currentTheater);
        });

        document.getElementById('svcMapCloseBtn').addEventListener('click', () => {
            mapModal.classList.remove('open');
        });
        mapModal.addEventListener('click', (e) => {
            if (e.target === mapModal) {
                mapModal.classList.remove('open');
            }
        });

        const contactModal = document.getElementById('svcContactModal');
        document.getElementById('svcContactBtn').addEventListener('click', () => {
            document.getElementById('svcContactBranch').textContent = getTheaterName(currentTheater);
            document.getElementById('svcContactHotline').textContent = currentTheater.hotline || '1900 6017';
            contactModal.classList.add('open');
        });
        document.getElementById('svcContactCloseBtn').addEventListener('click', () => {
            contactModal.classList.remove('open');
        });
        contactModal.addEventListener('click', (e) => {
            if (e.target === contactModal) contactModal.classList.remove('open');
        });

        window.addEventListener('svc:langChanged', () => {
            renderCityGrid();
            renderBranches(currentCityKey);
            updateTheaterTextOnly(currentTheater);
        });

        renderBranches(currentCityKey);
        updateShowcase(currentTheater);
    });
})();
