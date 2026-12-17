(function () {
    'use strict';

    document.addEventListener('DOMContentLoaded', () => {
        initDesktopHero();
        initMobileHeroCoverflow();
    });

    function initDesktopHero() {
        const shell = document.getElementById('svcHeroShell');
        const hero = document.getElementById('svcHeroCarousel');
        if (!hero) return;

        const slides = Array.from(hero.querySelectorAll('.svc-hero-slide'));
        const thumbs = Array.from(document.querySelectorAll('#svcHeroThumbs .svc-hero-thumb'));
        const thumbsContainer = document.getElementById('svcHeroThumbs');
        const prevBtn = document.getElementById('svcHeroPrev');
        const nextBtn = document.getElementById('svcHeroNext');
        const progressBar = document.getElementById('svcHeroProgressBar');

        if (slides.length <= 1) return;

        let index = 0;

        function centerActiveThumb() {
            const activeThumb = thumbs[index];
            if (!thumbsContainer || !activeThumb) return;
            const targetLeft = activeThumb.offsetLeft - (thumbsContainer.clientWidth / 2) + (activeThumb.offsetWidth / 2);
            thumbsContainer.scrollTo({ left: Math.max(0, targetLeft), behavior: 'smooth' });
        }

        function goTo(nextIndex) {
            index = (nextIndex + slides.length) % slides.length;
            slides.forEach((s, i) => s.classList.toggle('active', i === index));
            thumbs.forEach((t, i) => t.classList.toggle('active', i === index));
            centerActiveThumb();
        }

        function resetProgress() {
            if (!progressBar) return;
            progressBar.classList.remove('is-running');
            void progressBar.offsetWidth;
            progressBar.classList.add('is-running');
        }

        function pauseProgress() {
            if (shell) shell.classList.add('is-paused');
        }

        function resumeAndResetProgress() {
            if (shell) shell.classList.remove('is-paused');
            resetProgress();
        }

        if (prevBtn) {
            prevBtn.addEventListener('click', () => {
                goTo(index - 1);
                resetProgress();
            });
        }
        if (nextBtn) {
            nextBtn.addEventListener('click', () => {
                goTo(index + 1);
                resetProgress();
            });
        }

        thumbs.forEach((thumb, i) => {
            thumb.addEventListener('mouseenter', () => {
                if (i !== index) {
                    goTo(i);
                }
                resetProgress();
                pauseProgress();
            });
            thumb.addEventListener('click', () => {
                goTo(i);
                resetProgress();
                pauseProgress();
            });
        });

        if (progressBar) {
            progressBar.addEventListener('animationend', () => {
                goTo(index + 1);
                resetProgress();
            });
        }

        const hoverTarget = shell || hero;
        hoverTarget.addEventListener('mouseenter', pauseProgress);
        hoverTarget.addEventListener('mouseleave', resumeAndResetProgress);
        hoverTarget.addEventListener('pointerdown', pauseProgress);
        hoverTarget.addEventListener('dragstart', (e) => e.preventDefault());
        hoverTarget.addEventListener('selectstart', (e) => e.preventDefault());
        hoverTarget.addEventListener('copy', (e) => e.preventDefault());

        resetProgress();
    }

    function initMobileHeroCoverflow() {
        const root = document.getElementById('svcMobileHero');
        const stage = document.getElementById('svcMobileHeroStage');
        if (!root || !stage) return;

        const cards = Array.from(stage.querySelectorAll('.svc-mhero-poster-card'));
        const infos = Array.from(root.querySelectorAll('.svc-mhero-info-slide'));
        const dots = Array.from(root.querySelectorAll('.svc-mhero-dot'));
        if (!cards.length) return;

        let activeIdx = 0;
        let pointerStartX = 0;
        let isSwiping = false;
        let didSwipe = false;

        function render() {
            const total = cards.length;
            const prevIdx = (activeIdx - 1 + total) % total;
            const nextIdx = (activeIdx + 1) % total;

            cards.forEach((card, i) => {
                card.classList.toggle('is-active', i === activeIdx);
                card.classList.toggle('is-prev', total > 1 && i === prevIdx && i !== activeIdx);
                card.classList.toggle('is-next', total > 2 && i === nextIdx && i !== activeIdx && i !== prevIdx);
            });
            infos.forEach((info, i) => info.classList.toggle('active', i === activeIdx));
            dots.forEach((dot, i) => dot.classList.toggle('active', i === activeIdx));
        }

        function setIndex(next) {
            activeIdx = (next + cards.length) % cards.length;
            render();
        }

        stage.addEventListener('pointerdown', (e) => {
            pointerStartX = e.clientX;
            isSwiping = true;
            didSwipe = false;
        });

        stage.addEventListener('pointermove', (e) => {
            if (!isSwiping) return;
            if (Math.abs(e.clientX - pointerStartX) > 10) {
                didSwipe = true;
            }
        });

        function finishSwipe(e) {
            if (!isSwiping) return;
            isSwiping = false;
            const dx = e.clientX - pointerStartX;
            if (Math.abs(dx) >= 36) {
                setIndex(dx < 0 ? activeIdx + 1 : activeIdx - 1);
            }
        }

        stage.addEventListener('pointerup', finishSwipe);
        stage.addEventListener('pointercancel', () => {
            isSwiping = false;
        });

        cards.forEach((card, idx) => {
            card.addEventListener('click', () => {
                if (didSwipe) {
                    didSwipe = false;
                    return;
                }
                if (idx === activeIdx) {
                    const url = card.getAttribute('data-detail-url');
                    if (url) window.location.href = url;
                } else {
                    setIndex(idx);
                }
            });
        });

        dots.forEach((dot, idx) => {
            dot.addEventListener('click', () => setIndex(idx));
        });

        render();
    }
})();
