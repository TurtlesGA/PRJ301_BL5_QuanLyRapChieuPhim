(function () {
    'use strict';

    const THEATER_DATA = {
        'Ha Noi': [
            {
                id: 'hn-times',
                name: 'SVC Vincom Times City',
                address: 'Tầng B1, Vincom Mega Mall Times City, 458 Minh Khai, Hai Bà Trưng, Hà Nội',
                fax: '+84 24 3974 9999',
                hotline: '1900 6017',
                mapQuery: 'Vincom Mega Mall Times City Hanoi',
                images: [
                    'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=80'
                ]
            },
            {
                id: 'hn-royal',
                name: 'SVC Vincom Royal City',
                address: 'Tầng B2, Vincom Mega Mall Royal City, 72A Nguyễn Trãi, Thanh Xuân, Hà Nội',
                fax: '+84 24 6664 2222',
                hotline: '1900 6017',
                mapQuery: 'Vincom Mega Mall Royal City Hanoi',
                images: [
                    'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=80'
                ]
            },
            {
                id: 'hn-aeon',
                name: 'SVC Aeon Mall Long Biên',
                address: 'Tầng 4, TTTM Aeon Mall Long Biên, 27 Cổ Linh, Long Biên, Hà Nội',
                fax: '+84 24 3674 8888',
                hotline: '1900 6017',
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
                name: 'SVC Vincom Landmark 81',
                address: 'Tầng B1, Vincom Center Landmark 81, 772 Điện Biên Phủ, Bình Thạnh, TP. HCM',
                fax: '+84 28 3899 5555',
                hotline: '1900 6017',
                mapQuery: 'Landmark 81 Ho Chi Minh City',
                images: [
                    'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80'
                ]
            },
            {
                id: 'hcm-crescent',
                name: 'SVC Crescent Mall',
                address: 'Tầng 5, Crescent Mall, 101 Tôn Dật Tiên, Quận 7, TP. HCM',
                fax: '+84 28 5413 7777',
                hotline: '1900 6017',
                mapQuery: 'Crescent Mall District 7 Ho Chi Minh',
                images: [
                    'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=80'
                ]
            },
            {
                id: 'hcm-giga',
                name: 'SVC Giga Mall Thủ Đức',
                address: 'Tầng 6, TTTM Giga Mall, 240-242 Phạm Văn Đồng, TP. Thủ Đức, TP. HCM',
                fax: '+84 28 3726 3333',
                hotline: '1900 6017',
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
                name: 'SVC Vincom Imperia Hải Phòng',
                address: 'Tầng 4, Vincom Plaza Imperia, Số 1 Bạch Đằng, Hồng Bàng, Hải Phòng',
                fax: '+84 225 388 4444',
                hotline: '1900 6017',
                mapQuery: 'Vincom Plaza Imperia Hai Phong',
                images: [
                    'https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=80',
                    'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80'
                ]
            },
            {
                id: 'hp-aeon',
                name: 'SVC Aeon Mall Lê Chân',
                address: 'Tầng 3, TTTM Aeon Mall Hải Phòng Lê Chân, Số 10 Võ Nguyên Giáp, Lê Chân, Hải Phòng',
                fax: '+84 225 399 6666',
                hotline: '1900 6017',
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

    function renderBranches(city) {
        const container = document.getElementById('svcBranchList');
        if (!container) return;
        const list = THEATER_DATA[city] || [];
        container.innerHTML = '';

        list.forEach((theater, idx) => {
            const btn = document.createElement('button');
            btn.type = 'button';
            btn.className = 'svc-branch-btn' + (theater.id === currentTheater.id ? ' active' : '');
            btn.textContent = theater.name;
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

    function updateShowcase(theater) {
        document.getElementById('svcTheaterName').textContent = theater.name;
        document.getElementById('svcTheaterAddress').textContent = theater.address;
        document.getElementById('svcTheaterFax').textContent = theater.fax;
        document.getElementById('svcTheaterHotline').textContent = theater.hotline;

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

        // Map modal (stays inside the same theater page)
        const mapModal = document.getElementById('svcMapModal');
        const mapFrame = document.getElementById('svcMapFrame');
        const mapExternal = document.getElementById('svcMapExternalLink');

        document.getElementById('svcViewMapBtn').addEventListener('click', () => {
            const q = encodeURIComponent(currentTheater.mapQuery);
            document.getElementById('svcMapModalTitle').textContent = currentTheater.name;
            mapFrame.src = 'https://maps.google.com/maps?q=' + q + '&t=&z=15&ie=UTF8&iwloc=&output=embed';
            mapExternal.href = 'https://www.google.com/maps/search/?api=1&query=' + q;
            mapModal.classList.add('open');
        });

        document.getElementById('svcMapCloseBtn').addEventListener('click', () => {
            mapModal.classList.remove('open');
            mapFrame.src = '';
        });
        mapModal.addEventListener('click', (e) => {
            if (e.target === mapModal) {
                mapModal.classList.remove('open');
                mapFrame.src = '';
            }
        });

        // Contact modal
        const contactModal = document.getElementById('svcContactModal');
        document.getElementById('svcContactBtn').addEventListener('click', () => {
            document.getElementById('svcContactBranch').textContent = currentTheater.name;
            document.getElementById('svcContactHotline').textContent = currentTheater.hotline;
            contactModal.classList.add('open');
        });
        document.getElementById('svcContactCloseBtn').addEventListener('click', () => {
            contactModal.classList.remove('open');
        });
        contactModal.addEventListener('click', (e) => {
            if (e.target === contactModal) contactModal.classList.remove('open');
        });

        renderBranches(currentCity);
        updateShowcase(currentTheater);
    });
})();
