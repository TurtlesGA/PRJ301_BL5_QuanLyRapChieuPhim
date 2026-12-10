(function () {
    'use strict';

    const THEATER_DATA = {
        'Ha Noi': [
            {
                id: 'hn-times',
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
            },
            {
                id: 'hn-royal',
                nameVi: 'SVC Vincom Royal City',
                nameEn: 'SVC Vincom Royal City',
                addressVi: 'T\u1ea7ng B2, Vincom Mega Mall Royal City, 72A Nguy\u1ec5n Tr\u00e3i, Thanh Xu\u00e2n, H\u00e0 N\u1ed9i',
                addressEn: 'B2 Floor, Vincom Mega Mall Royal City, 72A Nguyen Trai, Thanh Xuan, Hanoi',
                fax: '+84 24 6664 2222',
                hotline: '1900 6017',
                lat: 21.0031,
                lng: 105.8156,
                mapQuery: 'Vincom Mega Mall Royal City Hanoi',
                images: [
                    'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=80'
                ]
            },
            {
                id: 'hn-aeon',
                nameVi: 'SVC Aeon Mall Long Bi\u00ean',
                nameEn: 'SVC Aeon Mall Long Bien',
                addressVi: 'T\u1ea7ng 4, TTTM Aeon Mall Long Bi\u00ean, 27 C\u1ed5 Linh, Long Bi\u00ean, H\u00e0 N\u1ed9i',
                addressEn: '4th Floor, Aeon Mall Long Bien, 27 Co Linh, Long Bien, Hanoi',
                fax: '+84 24 3674 8888',
                hotline: '1900 6017',
                lat: 21.0269,
                lng: 105.8994,
                mapQuery: 'Aeon Mall Long Bien Hanoi',
                images: [
                    'https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80'
                ]
            }
        ],
        'Ho Chi Minh': [
            {
                id: 'hcm-landmark',
                nameVi: 'SVC Vincom Landmark 81',
                nameEn: 'SVC Vincom Landmark 81',
                addressVi: 'T\u1ea7ng B1, Vincom Center Landmark 81, 772 \u0110i\u1ec7n Bi\u00ean Ph\u1ee7, B\u00ecnh Th\u1ea1nh, TP. HCM',
                addressEn: 'B1 Floor, Vincom Center Landmark 81, 772 Dien Bien Phu, Binh Thanh, Ho Chi Minh City',
                fax: '+84 28 3899 5555',
                hotline: '1900 6017',
                lat: 10.7950,
                lng: 106.7218,
                mapQuery: 'Landmark 81 Ho Chi Minh City',
                images: [
                    'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80'
                ]
            },
            {
                id: 'hcm-crescent',
                nameVi: 'SVC Crescent Mall',
                nameEn: 'SVC Crescent Mall',
                addressVi: 'T\u1ea7ng 5, Crescent Mall, 101 T\u00f4n D\u1eadt Ti\u00ean, Qu\u1eadn 7, TP. HCM',
                addressEn: '5th Floor, Crescent Mall, 101 Ton Dat Tien, District 7, Ho Chi Minh City',
                fax: '+84 28 5413 7777',
                hotline: '1900 6017',
                lat: 10.7289,
                lng: 106.7186,
                mapQuery: 'Crescent Mall District 7 Ho Chi Minh',
                images: [
                    'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=80'
                ]
            },
            {
                id: 'hcm-giga',
                nameVi: 'SVC Giga Mall Th\u1ee7 \u0110\u1ee9c',
                nameEn: 'SVC Giga Mall Thu Duc',
                addressVi: 'T\u1ea7ng 6, TTTM Giga Mall, 240-242 Ph\u1ea1m V\u0103n \u0110\u1ed3ng, TP. Th\u1ee7 \u0110\u1ee9c, TP. HCM',
                addressEn: '6th Floor, Giga Mall, 240-242 Pham Van Dong, Thu Duc City, Ho Chi Minh City',
                fax: '+84 28 3726 3333',
                hotline: '1900 6017',
                lat: 10.8278,
                lng: 106.7213,
                mapQuery: 'Giga Mall Pham Van Dong Thu Duc',
                images: [
                    'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=80'
                ]
            }
        ],
        'Hai Phong': [
            {
                id: 'hp-imperia',
                nameVi: 'SVC Vincom Imperia H\u1ea3i Ph\u00f2ng',
                nameEn: 'SVC Vincom Imperia Hai Phong',
                addressVi: 'T\u1ea7ng 4, Vincom Plaza Imperia, S\u1ed1 1 B\u1ea1ch \u0110\u1eb1ng, H\u1ed3ng B\u00e0ng, H\u1ea3i Ph\u00f2ng',
                addressEn: '4th Floor, Vincom Plaza Imperia, 1 Bach Dang, Hong Bang, Hai Phong',
                fax: '+84 225 388 4444',
                hotline: '1900 6017',
                lat: 20.8634,
                lng: 106.6634,
                mapQuery: 'Vincom Plaza Imperia Hai Phong',
                images: [
                    'https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80'
                ]
            },
            {
                id: 'hp-aeon',
                nameVi: 'SVC Aeon Mall L\u00ea Ch\u00e2n',
                nameEn: 'SVC Aeon Mall Le Chan',
                addressVi: 'T\u1ea7ng 3, TTTM Aeon Mall H\u1ea3i Ph\u00f2ng L\u00ea Ch\u00e2n, S\u1ed1 10 V\u00f5 Nguy\u00ean Gi\u00e1p, L\u00ea Ch\u00e2n, H\u1ea3i Ph\u00f2ng',
                addressEn: '3rd Floor, Aeon Mall Hai Phong Le Chan, 10 Vo Nguyen Giap, Le Chan, Hai Phong',
                fax: '+84 225 399 6666',
                hotline: '1900 6017',
                lat: 20.8323,
                lng: 106.6836,
                mapQuery: 'Aeon Mall Hai Phong Le Chan',
                images: [
                    'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80'
                ]
            }
        ]
    };

    let currentCity = 'Ha Noi';
    let currentTheater = THEATER_DATA['Ha Noi'][0];
    let slideIndex = 0;
    let slideTimer = null;

    function isEnglish() {
        if (window.SVCI18n && typeof window.SVCI18n.getLang === 'function') {
            return window.SVCI18n.getLang() === 'en';
        }
        return document.documentElement.getAttribute('data-svc-lang') === 'en';
    }

    function getTheaterName(theater) {
        return isEnglish() ? theater.nameEn : theater.nameVi;
    }

    function getTheaterAddress(theater) {
        return isEnglish() ? theater.addressEn : theater.addressVi;
    }

    function renderBranches(city) {
        const container = document.getElementById('svcBranchList');
        if (!container) return;
        const list = THEATER_DATA[city] || [];
        container.innerHTML = '';

        list.forEach((theater, idx) => {
            const btn = document.createElement('button');
            btn.type = 'button';
            btn.className = 'svc-branch-btn' + (theater.id === currentTheater.id ? ' active' : '');
            btn.textContent = getTheaterName(theater);
            btn.addEventListener('click', () => selectTheater(theater, btn));
            container.appendChild(btn);

            if (idx === 0 && !list.some(t => t.id === currentTheater.id)) {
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
        document.getElementById('svcTheaterFax').textContent = theater.fax;
        document.getElementById('svcTheaterHotline').textContent = theater.hotline;
    }

    function updateShowcase(theater) {
        updateTheaterTextOnly(theater);

        const slidesWrap = document.getElementById('svcTheaterSlides');
        slidesWrap.innerHTML = '';
        theater.images.forEach((img, idx) => {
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
        const cityBtns = document.querySelectorAll('.svc-city-btn');
        if (!cityBtns.length) return;

        cityBtns.forEach(btn => {
            btn.addEventListener('click', () => {
                cityBtns.forEach(b => b.classList.remove('active'));
                btn.classList.add('active');
                currentCity = btn.getAttribute('data-city');
                const first = (THEATER_DATA[currentCity] || [])[0];
                if (first) currentTheater = first;
                renderBranches(currentCity);
                if (first) selectTheater(first, document.querySelector('.svc-branch-btn'));
            });
        });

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
            const lat = theater.lat || 21.0285;
            const lng = theater.lng || 105.8542;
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
            const q = encodeURIComponent(currentTheater.mapQuery);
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
            document.getElementById('svcContactHotline').textContent = currentTheater.hotline;
            contactModal.classList.add('open');
        });
        document.getElementById('svcContactCloseBtn').addEventListener('click', () => {
            contactModal.classList.remove('open');
        });
        contactModal.addEventListener('click', (e) => {
            if (e.target === contactModal) contactModal.classList.remove('open');
        });

        window.addEventListener('svc:langChanged', () => {
            renderBranches(currentCity);
            updateTheaterTextOnly(currentTheater);
        });

        renderBranches(currentCity);
        updateShowcase(currentTheater);
    });
})();
