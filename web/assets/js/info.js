(function () {
    'use strict';

    function switchInfoPanel(targetPage, pushHistory) {
        if (!targetPage) return;
        const panels = document.querySelectorAll('.svc-info-panel');
        const navLinks = document.querySelectorAll('.svc-info-nav-link[data-info-page]');
        const targetPanel = document.querySelector('.svc-info-panel[data-info-panel="' + targetPage + '"]');
        if (!targetPanel) return;

        panels.forEach(function (panel) {
            panel.classList.toggle('active', panel === targetPanel);
        });
        navLinks.forEach(function (link) {
            link.classList.toggle('active', link.getAttribute('data-info-page') === targetPage);
        });

        if (pushHistory) {
            const url = new URL(window.location.href);
            url.searchParams.set('page', targetPage);
            window.history.pushState({ page: targetPage }, '', url.toString());
        }

        const article = document.getElementById('svcInfoArticle');
        if (article) {
            article.scrollIntoView({ behavior: 'smooth', block: 'start' });
        }

        if (window.innerWidth <= 860) {
            const activeTab = document.querySelector('.svc-info-nav-link.active');
            if (activeTab && typeof activeTab.scrollIntoView === 'function') {
                activeTab.scrollIntoView({ behavior: 'smooth', inline: 'center', block: 'nearest' });
            }
        }
    }

    document.addEventListener('DOMContentLoaded', function () {
        document.addEventListener('click', function (e) {
            const sideLink = e.target.closest('.svc-info-nav-link[data-info-page]');
            if (sideLink) {
                e.preventDefault();
                switchInfoPanel(sideLink.getAttribute('data-info-page'), true);
                return;
            }

            const jumpLink = e.target.closest('[data-info-jump]');
            if (jumpLink) {
                e.preventDefault();
                switchInfoPanel(jumpLink.getAttribute('data-info-jump'), true);
            }
        });

        window.addEventListener('popstate', function () {
            const params = new URLSearchParams(window.location.search);
            const page = params.get('page') || 'about';
            switchInfoPanel(page, false);
        });

        initCareersCarousel();
        initAboutGalleryLightbox();
        initHorizontalDragScroll('.svc-info-nav');
    });

    function initHorizontalDragScroll(selector) {
        const el = document.querySelector(selector);
        if (!el) return;

        let active = false;
        let didDrag = false;
        let startX = 0;
        let originLeft = 0;

        el.addEventListener('pointerdown', function (e) {
            if (e.pointerType !== 'mouse' || e.button !== 0) return;
            if (el.scrollWidth <= el.clientWidth) return;
            active = true;
            didDrag = false;
            startX = e.clientX;
            originLeft = el.scrollLeft;
            el.classList.add('is-dragging');
        });

        window.addEventListener('pointermove', function (e) {
            if (!active) return;
            const dx = e.clientX - startX;
            if (Math.abs(dx) > 4) {
                didDrag = true;
            }
            if (didDrag) {
                el.scrollLeft = originLeft - dx;
            }
        });

        function stopDrag() {
            if (!active) return;
            active = false;
            el.classList.remove('is-dragging');
            if (didDrag) {
                window.setTimeout(function () {
                    didDrag = false;
                }, 40);
            }
        }

        window.addEventListener('pointerup', stopDrag);
        window.addEventListener('pointercancel', stopDrag);

        el.addEventListener('click', function (e) {
            if (didDrag) {
                e.preventDefault();
                e.stopPropagation();
                didDrag = false;
            }
        }, true);

        el.addEventListener('dragstart', function (e) {
            if (el.scrollWidth > el.clientWidth) {
                e.preventDefault();
            }
        });

        el.addEventListener('wheel', function (e) {
            if (el.scrollWidth <= el.clientWidth) return;
            if (Math.abs(e.deltaY) > Math.abs(e.deltaX)) {
                e.preventDefault();
                el.scrollLeft += e.deltaY;
            }
        }, { passive: false });
    }

    function initCareersCarousel() {
        const root = document.getElementById('svcCareersCarousel');
        if (!root) return;
        const slides = Array.prototype.slice.call(root.querySelectorAll('.svc-careers-slide'));
        const dots = Array.prototype.slice.call(root.querySelectorAll('.svc-careers-dot'));
        const prevBtn = root.querySelector('.svc-careers-prev');
        const nextBtn = root.querySelector('.svc-careers-next');
        if (!slides.length) return;

        let index = 0;
        let timer = null;

        function goTo(nextIdx) {
            index = (nextIdx + slides.length) % slides.length;
            slides.forEach(function (s, i) {
                s.classList.toggle('active', i === index);
            });
            dots.forEach(function (d, i) {
                d.classList.toggle('active', i === index);
            });
        }

        function startAuto() {
            stopAuto();
            timer = window.setInterval(function () {
                goTo(index + 1);
            }, 5000);
        }

        function stopAuto() {
            if (timer) {
                window.clearInterval(timer);
                timer = null;
            }
        }

        if (prevBtn) {
            prevBtn.addEventListener('click', function () {
                goTo(index - 1);
                startAuto();
            });
        }
        if (nextBtn) {
            nextBtn.addEventListener('click', function () {
                goTo(index + 1);
                startAuto();
            });
        }
        dots.forEach(function (dot) {
            dot.addEventListener('click', function () {
                const target = parseInt(dot.getAttribute('data-slide') || '0', 10);
                goTo(target);
                startAuto();
            });
        });

        root.addEventListener('mouseenter', stopAuto);
        root.addEventListener('mouseleave', startAuto);
        startAuto();
    }

    function initAboutGalleryLightbox() {
        const thumbs = Array.prototype.slice.call(document.querySelectorAll('.svc-about-gallery-3x3 img'));
        if (!thumbs.length) return;

        let overlay = null;
        let stage = null;
        let frame = null;
        let imgEl = null;
        let counterEl = null;
        let zoomLabelEl = null;
        let dots = [];
        let currentIdx = 0;

        let scale = 1;
        let tx = 0;
        let ty = 0;
        let activePointerId = null;
        let dragMoved = false;
        let startX = 0;
        let startY = 0;
        let originTx = 0;
        let originTy = 0;

        function clampPan() {
            if (!imgEl || !frame) return;
            const baseW = imgEl.offsetWidth;
            const baseH = imgEl.offsetHeight;
            const frameW = frame.clientWidth;
            const frameH = frame.clientHeight;
            const maxTx = Math.max(0, (baseW * scale - frameW) / 2);
            const maxTy = Math.max(0, (baseH * scale - frameH) / 2);
            tx = Math.max(-maxTx, Math.min(maxTx, tx));
            ty = Math.max(-maxTy, Math.min(maxTy, ty));
        }

        function applyTransform() {
            if (!imgEl) return;
            clampPan();
            imgEl.style.transform = 'translate3d(' + tx + 'px, ' + ty + 'px, 0) scale(' + scale + ')';
            imgEl.classList.toggle('is-zoomed', scale > 1);
            if (zoomLabelEl) {
                zoomLabelEl.textContent = Math.round(scale * 100) + '%';
            }
        }

        function resetZoom() {
            scale = 1;
            tx = 0;
            ty = 0;
            activePointerId = null;
            if (imgEl) imgEl.classList.remove('is-dragging');
            applyTransform();
        }

        function setZoom(nextScale, clientX, clientY) {
            const clamped = Math.max(1, Math.min(4, Math.round(nextScale * 100) / 100));
            if (clamped === 1) {
                scale = 1;
                tx = 0;
                ty = 0;
                applyTransform();
                return;
            }
            if (frame && typeof clientX === 'number' && typeof clientY === 'number' && scale > 0) {
                const rect = frame.getBoundingClientRect();
                const cx = clientX - (rect.left + rect.width / 2);
                const cy = clientY - (rect.top + rect.height / 2);
                const ratio = clamped / scale;
                tx = cx - (cx - tx) * ratio;
                ty = cy - (cy - ty) * ratio;
            }
            scale = clamped;
            applyTransform();
        }

        function buildOverlay() {
            overlay = document.createElement('div');
            overlay.id = 'svcGalleryLightbox';
            overlay.className = 'svc-lightbox';
            overlay.setAttribute('role', 'dialog');
            overlay.setAttribute('aria-modal', 'true');
            overlay.setAttribute('aria-label', 'SVC Gallery Lightbox');

            const topbar = document.createElement('div');
            topbar.className = 'svc-lightbox-topbar';

            counterEl = document.createElement('span');
            counterEl.className = 'svc-lightbox-counter';

            const controls = document.createElement('div');
            controls.className = 'svc-lightbox-controls';

            const zoomOutBtn = document.createElement('button');
            zoomOutBtn.type = 'button';
            zoomOutBtn.className = 'svc-lightbox-toolbtn';
            zoomOutBtn.setAttribute('aria-label', 'Zoom out');
            zoomOutBtn.textContent = '-';

            zoomLabelEl = document.createElement('span');
            zoomLabelEl.className = 'svc-lightbox-zoom-label';
            zoomLabelEl.textContent = '100%';

            const zoomInBtn = document.createElement('button');
            zoomInBtn.type = 'button';
            zoomInBtn.className = 'svc-lightbox-toolbtn';
            zoomInBtn.setAttribute('aria-label', 'Zoom in');
            zoomInBtn.textContent = '+';

            const resetBtn = document.createElement('button');
            resetBtn.type = 'button';
            resetBtn.className = 'svc-lightbox-toolbtn svc-lightbox-reset';
            resetBtn.setAttribute('aria-label', 'Reset zoom');
            resetBtn.textContent = 'Reset';

            const closeBtn = document.createElement('button');
            closeBtn.type = 'button';
            closeBtn.className = 'svc-lightbox-close';
            closeBtn.setAttribute('aria-label', 'Close');
            closeBtn.textContent = '\u00d7';

            controls.appendChild(zoomOutBtn);
            controls.appendChild(zoomLabelEl);
            controls.appendChild(zoomInBtn);
            controls.appendChild(resetBtn);
            controls.appendChild(closeBtn);

            topbar.appendChild(counterEl);
            topbar.appendChild(controls);

            const prevBtn = document.createElement('button');
            prevBtn.type = 'button';
            prevBtn.className = 'svc-lightbox-nav svc-lightbox-prev';
            prevBtn.setAttribute('aria-label', 'Previous image');
            prevBtn.textContent = '\u2039';

            const nextBtn = document.createElement('button');
            nextBtn.type = 'button';
            nextBtn.className = 'svc-lightbox-nav svc-lightbox-next';
            nextBtn.setAttribute('aria-label', 'Next image');
            nextBtn.textContent = '\u203a';

            stage = document.createElement('div');
            stage.className = 'svc-lightbox-stage';

            frame = document.createElement('div');
            frame.className = 'svc-lightbox-frame';

            imgEl = document.createElement('img');
            imgEl.className = 'svc-lightbox-img';
            imgEl.draggable = false;
            imgEl.alt = '';
            frame.appendChild(imgEl);
            stage.appendChild(frame);

            const dotsWrap = document.createElement('div');
            dotsWrap.className = 'svc-lightbox-dots';
            dotsWrap.setAttribute('role', 'tablist');
            dotsWrap.setAttribute('aria-label', 'Image pagination');

            dots = thumbs.map(function (_, i) {
                const dot = document.createElement('button');
                dot.type = 'button';
                dot.className = 'svc-lightbox-dot';
                dot.setAttribute('aria-label', 'Image ' + (i + 1));
                dot.addEventListener('click', function (e) {
                    e.stopPropagation();
                    showImage(i);
                });
                dotsWrap.appendChild(dot);
                return dot;
            });

            overlay.appendChild(topbar);
            overlay.appendChild(prevBtn);
            overlay.appendChild(stage);
            overlay.appendChild(nextBtn);
            overlay.appendChild(dotsWrap);
            document.body.appendChild(overlay);

            closeBtn.addEventListener('click', closeLightbox);
            zoomInBtn.addEventListener('click', function (e) {
                e.stopPropagation();
                setZoom(scale + 0.4);
            });
            zoomOutBtn.addEventListener('click', function (e) {
                e.stopPropagation();
                setZoom(scale - 0.4);
            });
            resetBtn.addEventListener('click', function (e) {
                e.stopPropagation();
                resetZoom();
            });
            prevBtn.addEventListener('click', function (e) {
                e.stopPropagation();
                showImage(currentIdx - 1);
            });
            nextBtn.addEventListener('click', function (e) {
                e.stopPropagation();
                showImage(currentIdx + 1);
            });

            frame.addEventListener('pointerdown', function (e) {
                if (e.button !== 0) return;
                e.preventDefault();
                dragMoved = false;
                startX = e.clientX;
                startY = e.clientY;
                originTx = tx;
                originTy = ty;
                if (scale > 1) {
                    activePointerId = e.pointerId;
                    try { frame.setPointerCapture(e.pointerId); } catch (err) { /* ignore */ }
                    imgEl.classList.add('is-dragging');
                }
            });

            frame.addEventListener('pointermove', function (e) {
                if (activePointerId !== e.pointerId) return;
                const dx = e.clientX - startX;
                const dy = e.clientY - startY;
                if (Math.abs(dx) > 4 || Math.abs(dy) > 4) {
                    dragMoved = true;
                }
                tx = originTx + dx;
                ty = originTy + dy;
                applyTransform();
            });

            function endPointer(e) {
                if (activePointerId !== e.pointerId) return;
                activePointerId = null;
                imgEl.classList.remove('is-dragging');
                try {
                    if (frame.hasPointerCapture(e.pointerId)) {
                        frame.releasePointerCapture(e.pointerId);
                    }
                } catch (err) { /* ignore */ }
            }

            frame.addEventListener('pointerup', endPointer);
            frame.addEventListener('pointercancel', endPointer);

            frame.addEventListener('click', function (e) {
                e.stopPropagation();
                if (dragMoved) {
                    dragMoved = false;
                    return;
                }
                if (scale > 1) {
                    resetZoom();
                } else {
                    setZoom(2.2, e.clientX, e.clientY);
                }
            });

            frame.addEventListener('wheel', function (e) {
                e.preventDefault();
                const step = e.deltaY < 0 ? 0.25 : -0.25;
                setZoom(scale + step, e.clientX, e.clientY);
            }, { passive: false });

            overlay.addEventListener('click', function (e) {
                if (e.target === overlay || e.target === stage) {
                    closeLightbox();
                }
            });
            window.addEventListener('resize', function () {
                if (overlay && overlay.classList.contains('open')) {
                    applyTransform();
                }
            });
            document.addEventListener('keydown', function (e) {
                if (!overlay || !overlay.classList.contains('open')) return;
                if (e.key === 'Escape') closeLightbox();
                else if (e.key === 'ArrowLeft') showImage(currentIdx - 1);
                else if (e.key === 'ArrowRight') showImage(currentIdx + 1);
                else if (e.key === '+' || e.key === '=') setZoom(scale + 0.4);
                else if (e.key === '-') setZoom(scale - 0.4);
                else if (e.key === '0') resetZoom();
            });
        }

        function showImage(idx) {
            currentIdx = (idx + thumbs.length) % thumbs.length;
            resetZoom();
            const src = thumbs[currentIdx].getAttribute('src') || '';
            imgEl.src = src.replace('w=700', 'w=1800');
            imgEl.alt = thumbs[currentIdx].getAttribute('alt') || 'SVC Cinema';
            if (counterEl) {
                counterEl.textContent = (currentIdx + 1) + ' / ' + thumbs.length;
            }
            dots.forEach(function (d, i) {
                d.classList.toggle('active', i === currentIdx);
            });
        }

        function openLightbox(idx) {
            if (!overlay) buildOverlay();
            showImage(idx);
            overlay.classList.add('open');
            document.body.style.overflow = 'hidden';
        }

        function closeLightbox() {
            if (!overlay) return;
            resetZoom();
            overlay.classList.remove('open');
            document.body.style.overflow = '';
        }

        thumbs.forEach(function (thumb, idx) {
            thumb.addEventListener('click', function () {
                openLightbox(idx);
            });
        });
    }
})();
