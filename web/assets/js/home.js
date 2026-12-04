(function () {
    'use strict';

    document.addEventListener('DOMContentLoaded', () => {
        const hero = document.getElementById('svcHeroCarousel');
        if (!hero) return;

        const slides = Array.from(hero.querySelectorAll('.svc-hero-slide'));
        const dots = Array.from(hero.querySelectorAll('.svc-hero-dot'));
        const prevBtn = document.getElementById('svcHeroPrev');
        const nextBtn = document.getElementById('svcHeroNext');

        if (slides.length <= 1) return;

        let index = 0;
        let timer = null;

        function goTo(nextIndex) {
            index = (nextIndex + slides.length) % slides.length;
            slides.forEach((s, i) => s.classList.toggle('active', i === index));
            dots.forEach((d, i) => d.classList.toggle('active', i === index));
        }

        function startAuto() {
            stopAuto();
            timer = setInterval(() => goTo(index + 1), 6000);
        }

        function stopAuto() {
            if (timer) {
                clearInterval(timer);
                timer = null;
            }
        }

        if (prevBtn) prevBtn.addEventListener('click', () => { goTo(index - 1); startAuto(); });
        if (nextBtn) nextBtn.addEventListener('click', () => { goTo(index + 1); startAuto(); });

        dots.forEach((dot, i) => {
            dot.addEventListener('click', () => { goTo(i); startAuto(); });
        });

        hero.addEventListener('mouseenter', stopAuto);
        hero.addEventListener('mouseleave', startAuto);

        startAuto();
    });
})();
