(function () {
    'use strict';

    function setupTabs() {
        const tabBtns = document.querySelectorAll('.svc-tab-btn');
        const panels = document.querySelectorAll('.svc-tab-panel');
        if (!tabBtns.length) return;

        function activateTab(tabName) {
            tabBtns.forEach(b => b.classList.toggle('active', b.getAttribute('data-tab') === tabName));
            panels.forEach(p => p.classList.toggle('active', p.getAttribute('data-panel') === tabName));
        }

        tabBtns.forEach(btn => {
            btn.addEventListener('click', () => activateTab(btn.getAttribute('data-tab')));
        });

        const watchTrailerBtn = document.getElementById('svcWatchTrailerBtn');
        const tabsSection = document.getElementById('svcDetailTabs');
        if (watchTrailerBtn && tabsSection) {
            watchTrailerBtn.addEventListener('click', () => {
                activateTab('trailer');
                tabsSection.scrollIntoView({ behavior: 'smooth', block: 'start' });
            });
        }
    }

    function setupPosterMagnifier() {
        const stage = document.getElementById('svcPosterZoomStage');
        const img = document.getElementById('svcDetailPosterImg');
        const lens = document.getElementById('svcZoomLens');
        const result = document.getElementById('svcZoomResult');
        if (!stage || !img || !lens || !result) return;

        function moveLens(e) {
            const rect = img.getBoundingClientRect();
            if (!rect.width || !rect.height) return;

            const cx = result.offsetWidth / lens.offsetWidth;
            const cy = result.offsetHeight / lens.offsetHeight;
            result.style.backgroundSize = (rect.width * cx) + 'px ' + (rect.height * cy) + 'px';

            let x = e.clientX - rect.left - lens.offsetWidth / 2;
            let y = e.clientY - rect.top - lens.offsetHeight / 2;
            x = Math.max(0, Math.min(x, rect.width - lens.offsetWidth));
            y = Math.max(0, Math.min(y, rect.height - lens.offsetHeight));

            lens.style.left = x + 'px';
            lens.style.top = y + 'px';
            result.style.backgroundPosition = '-' + (x * cx) + 'px -' + (y * cy) + 'px';
        }

        stage.addEventListener('mouseenter', () => {
            if (window.innerWidth < 960) return;
            stage.classList.add('zooming');
        });
        stage.addEventListener('mouseleave', () => {
            stage.classList.remove('zooming');
        });
        stage.addEventListener('mousemove', moveLens);
    }

    function setupGalleryLightbox() {
        const items = Array.from(document.querySelectorAll('.svc-gallery-item'));
        const lightbox = document.getElementById('svcGalleryLightbox');
        const lbImg = document.getElementById('svcLightboxImg');
        const lbCaption = document.getElementById('svcLightboxCaption');
        const lbStage = document.getElementById('svcLightboxStage');
        const zoomBtn = document.getElementById('svcLightboxZoomBtn');
        const closeBtn = document.getElementById('svcLightboxCloseBtn');
        const prevBtn = document.getElementById('svcLightboxPrev');
        const nextBtn = document.getElementById('svcLightboxNext');

        if (!items.length || !lightbox || !lbImg) return;

        let currentIdx = 0;
        let isZoomed = false;

        function setZoom(state) {
            isZoomed = state;
            lbStage.classList.toggle('zoomed', isZoomed);
            if (!isZoomed) {
                lbImg.style.transformOrigin = 'center center';
            }
            if (zoomBtn) {
                zoomBtn.innerHTML = isZoomed
                    ? '<i class="ti ti-zoom-out"></i>'
                    : '<i class="ti ti-zoom-in"></i>';
            }
        }

        function showImage(idx) {
            currentIdx = (idx + items.length) % items.length;
            const el = items[currentIdx];
            lbImg.src = el.getAttribute('data-img') || '';
            lbCaption.textContent = el.getAttribute('data-caption') || '';
            setZoom(false);
        }

        function openLightbox(idx) {
            showImage(idx);
            lightbox.classList.add('open');
        }

        function closeLightbox() {
            lightbox.classList.remove('open');
            setZoom(false);
        }

        items.forEach((item, idx) => {
            item.addEventListener('click', () => openLightbox(idx));
        });

        if (prevBtn) prevBtn.addEventListener('click', () => showImage(currentIdx - 1));
        if (nextBtn) nextBtn.addEventListener('click', () => showImage(currentIdx + 1));
        if (closeBtn) closeBtn.addEventListener('click', closeLightbox);
        if (zoomBtn) zoomBtn.addEventListener('click', () => setZoom(!isZoomed));

        lbImg.addEventListener('click', () => setZoom(!isZoomed));
        lbStage.addEventListener('mousemove', (e) => {
            if (!isZoomed) return;
            const rect = lbStage.getBoundingClientRect();
            const px = ((e.clientX - rect.left) / rect.width) * 100;
            const py = ((e.clientY - rect.top) / rect.height) * 100;
            lbImg.style.transformOrigin = px + '% ' + py + '%';
        });

        lightbox.addEventListener('click', (e) => {
            if (e.target === lightbox) closeLightbox();
        });

        document.addEventListener('keydown', (e) => {
            if (!lightbox.classList.contains('open')) return;
            if (e.key === 'Escape') closeLightbox();
            if (e.key === 'ArrowLeft') showImage(currentIdx - 1);
            if (e.key === 'ArrowRight') showImage(currentIdx + 1);
        });
    }

    document.addEventListener('DOMContentLoaded', () => {
        setupTabs();
        setupPosterMagnifier();
        setupGalleryLightbox();
    });
})();
