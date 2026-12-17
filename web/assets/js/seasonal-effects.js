(function () {
    'use strict';

    var STORAGE_KEY = 'svc_effects_enabled';
    var effect = (document.body && document.body.getAttribute('data-svc-effect')) || 'NONE';
    var reducedMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;

    function isEffectsEnabled() {
        try {
            return localStorage.getItem(STORAGE_KEY) !== '0';
        } catch (e) {
            return true;
        }
    }

    function setEffectsEnabled(enabled) {
        try {
            localStorage.setItem(STORAGE_KEY, enabled ? '1' : '0');
        } catch (e) {}
    }

    var canvas = null;
    var ctx = null;
    var width = 0;
    var height = 0;
    var particles = [];
    var rafId = null;
    var initialized = false;

    function resize() {
        if (!canvas || !ctx) return;
        var dpr = Math.min(window.devicePixelRatio || 1, 2);
        width = window.innerWidth;
        height = window.innerHeight;
        canvas.width = Math.floor(width * dpr);
        canvas.height = Math.floor(height * dpr);
        ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    }

    function rand(min, max) {
        return Math.random() * (max - min) + min;
    }

    function createParticle(startAtTop) {
        var isStar = effect === 'STARS';
        return {
            x: rand(0, width),
            y: startAtTop ? rand(-height * 0.25, -10) : rand(0, height),
            size: effect === 'SNOW' ? rand(2.2, 5.5)
                : effect === 'STARS' ? rand(1.4, 3.6)
                : rand(6, 13),
            speedY: isStar ? rand(0.1, 0.35) : rand(0.8, 2.2),
            speedX: effect === 'PETALS' || effect === 'AUTUMN' ? rand(0.3, 1.1) : rand(-0.4, 0.4),
            swayAmp: rand(0.3, 1.2),
            swayFreq: rand(0.01, 0.03),
            phase: rand(0, Math.PI * 2),
            rot: rand(0, Math.PI * 2),
            rotSpeed: rand(-0.025, 0.025),
            alpha: rand(0.45, 0.9),
            huePick: Math.random()
        };
    }

    function initParticles() {
        var targetCount = Math.min(68, Math.max(28, Math.floor(width / 24)));
        particles = [];
        for (var i = 0; i < targetCount; i++) {
            particles.push(createParticle(false));
        }
    }

    function drawHeart(x, y, size, rot, alpha, pick) {
        ctx.save();
        ctx.translate(x, y);
        ctx.rotate(rot * 0.35);
        ctx.globalAlpha = alpha;
        ctx.fillStyle = pick > 0.45 ? '#fb7185' : '#f43f5e';
        var s = size * 0.55;
        ctx.beginPath();
        ctx.moveTo(0, s * 0.4);
        ctx.bezierCurveTo(-s, -s * 0.5, -s * 1.4, s * 0.7, 0, s * 1.55);
        ctx.bezierCurveTo(s * 1.4, s * 0.7, s, -s * 0.5, 0, s * 0.4);
        ctx.fill();
        ctx.restore();
    }

    function drawPetal(x, y, size, rot, alpha, pick, isAutumn) {
        ctx.save();
        ctx.translate(x, y);
        ctx.rotate(rot);
        ctx.globalAlpha = alpha;
        if (isAutumn) {
            ctx.fillStyle = pick > 0.5 ? '#f59e0b' : (pick > 0.2 ? '#ea580c' : '#dc2626');
        } else {
            ctx.fillStyle = pick > 0.45 ? '#fda4af' : '#fde047';
        }
        ctx.beginPath();
        ctx.ellipse(0, 0, size * 0.58, size * 0.32, 0, 0, Math.PI * 2);
        ctx.fill();
        ctx.restore();
    }

    function drawStar(x, y, size, phase, alpha) {
        var twinkle = 0.4 + 0.6 * Math.abs(Math.sin(phase));
        ctx.save();
        ctx.globalAlpha = alpha * twinkle;
        ctx.fillStyle = '#fde68a';
        ctx.beginPath();
        ctx.arc(x, y, size, 0, Math.PI * 2);
        ctx.fill();
        ctx.restore();
    }

    function drawSnow(x, y, size, alpha) {
        ctx.save();
        ctx.globalAlpha = alpha;
        ctx.fillStyle = '#f8fafc';
        ctx.beginPath();
        ctx.arc(x, y, size, 0, Math.PI * 2);
        ctx.fill();
        ctx.restore();
    }

    function step() {
        ctx.clearRect(0, 0, width, height);
        for (var i = 0; i < particles.length; i++) {
            var p = particles[i];
            p.phase += p.swayFreq;
            p.rot += p.rotSpeed;
            p.y += p.speedY;
            p.x += p.speedX + Math.sin(p.phase) * p.swayAmp;

            if (p.y > height + 20 || p.x < -30 || p.x > width + 30) {
                particles[i] = createParticle(true);
                continue;
            }

            if (effect === 'SNOW') {
                drawSnow(p.x, p.y, p.size, p.alpha);
            } else if (effect === 'HEARTS') {
                drawHeart(p.x, p.y, p.size, p.rot, p.alpha, p.huePick);
            } else if (effect === 'PETALS') {
                drawPetal(p.x, p.y, p.size, p.rot, p.alpha, p.huePick, false);
            } else if (effect === 'AUTUMN') {
                drawPetal(p.x, p.y, p.size, p.rot, p.alpha, p.huePick, true);
            } else if (effect === 'STARS') {
                drawStar(p.x, p.y, p.size, p.phase, p.alpha);
            }
        }
        rafId = window.requestAnimationFrame(step);
    }

    function ensureCanvas() {
        if (initialized) return true;
        if (!effect || effect === 'NONE' || reducedMotion || !document.body) return false;
        canvas = document.createElement('canvas');
        canvas.id = 'svcSeasonalCanvas';
        canvas.setAttribute('aria-hidden', 'true');
        canvas.style.position = 'fixed';
        canvas.style.inset = '0';
        canvas.style.width = '100%';
        canvas.style.height = '100%';
        canvas.style.pointerEvents = 'none';
        canvas.style.zIndex = '9998';
        document.body.appendChild(canvas);

        ctx = canvas.getContext('2d');
        if (!ctx) return false;
        resize();
        initParticles();
        initialized = true;
        return true;
    }

    function start() {
        if (!ensureCanvas()) return;
        if (rafId == null) {
            rafId = window.requestAnimationFrame(step);
        }
    }

    function stop() {
        if (rafId != null) {
            window.cancelAnimationFrame(rafId);
            rafId = null;
        }
        if (ctx && canvas) {
            ctx.clearRect(0, 0, width, height);
        }
    }

    function applyState(enabled) {
        if (document.body) {
            document.body.classList.toggle('svc-fx-off', !enabled);
        }
        document.querySelectorAll('.svc-fx-toggle-input').forEach(function (input) {
            input.checked = enabled;
        });
        if (enabled && !document.hidden) {
            start();
        } else {
            stop();
        }
    }

    function bindToggles() {
        var enabled = isEffectsEnabled();
        applyState(enabled);

        document.querySelectorAll('.svc-user-fx-row').forEach(function (row) {
            row.addEventListener('click', function (e) {
                e.stopPropagation();
            });
        });

        document.querySelectorAll('.svc-fx-toggle-input').forEach(function (input) {
            input.addEventListener('change', function () {
                var next = !!input.checked;
                setEffectsEnabled(next);
                applyState(next);
            });
        });
    }

    window.addEventListener('resize', function () {
        if (!initialized) return;
        resize();
        initParticles();
    });

    document.addEventListener('visibilitychange', function () {
        if (document.hidden) {
            stop();
        } else if (isEffectsEnabled()) {
            start();
        }
    });

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', bindToggles);
    } else {
        bindToggles();
    }
})();
