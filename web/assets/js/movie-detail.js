(function () {
    'use strict';

    function setupTabs() {
        const tabBtns = document.querySelectorAll('.svc-tab-btn');
        const panels = document.querySelectorAll('.svc-tab-panel');
        const trailerIframe = document.getElementById('svcTrailerIframe');
        if (!tabBtns.length) return;

        if (trailerIframe) {
            const src = trailerIframe.getAttribute('src') || '';
            if (src.includes('youtube.com/embed/') && !src.includes('enablejsapi=1')) {
                const sep = src.includes('?') ? '&' : '?';
                trailerIframe.setAttribute('src', src + sep + 'enablejsapi=1&rel=0');
            }
        }

        function pauseTrailer() {
            if (trailerIframe && trailerIframe.contentWindow) {
                trailerIframe.contentWindow.postMessage(
                    JSON.stringify({ event: 'command', func: 'pauseVideo', args: [] }),
                    '*'
                );
            }
            const nativeVideo = document.querySelector('.svc-trailer-box video');
            if (nativeVideo && !nativeVideo.paused) {
                nativeVideo.pause();
            }
        }

        function activateTab(tabName) {
            if (tabName !== 'trailer') {
                pauseTrailer();
            }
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
            if (!rect.width || !rect.height) return;
            const px = Math.max(0, Math.min(100, ((e.clientX - rect.left) / rect.width) * 100));
            const py = Math.max(0, Math.min(100, ((e.clientY - rect.top) / rect.height) * 100));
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

    function setupMovieReviews() {
        const panel = document.getElementById('svcReviewsPanel');
        if (!panel) return;

        const movieId = panel.getAttribute('data-movie-id');
        const isLoggedIn = panel.getAttribute('data-logged-in') === 'true';
        const listEl = document.getElementById('svcReviewList');
        const pagEl = document.getElementById('svcReviewPagination');
        const form = document.getElementById('svcCreateReviewForm');
        const commentEl = document.getElementById('svcReviewComment');
        const charCountEl = document.getElementById('svcReviewCharCount');
        const anonEl = document.getElementById('svcReviewAnonymous');
        const alertEl = document.getElementById('svcReviewFormAlert');
        const createPicker = document.getElementById('svcCreateStarPicker');
        const submitBtn = document.getElementById('svcReviewSubmitBtn');

        const ctx = (typeof window.SVC_CONTEXT_PATH === 'string') ? window.SVC_CONTEXT_PATH : '';
        let currentPage = 1;
        let lastReviewData = null;

        function t(key, fallback) {
            if (window.SVCI18n && typeof window.SVCI18n.t === 'function') {
                return window.SVCI18n.t(key, fallback);
            }
            return fallback;
        }

        function escapeHtml(str) {
            return String(str || '')
                .replace(/&/g, '&amp;')
                .replace(/</g, '&lt;')
                .replace(/>/g, '&gt;')
                .replace(/"/g, '&quot;');
        }

        function bindStarPicker(pickerEl) {
            if (!pickerEl) return;
            const btns = pickerEl.querySelectorAll('.svc-star-btn');
            function paint(val) {
                pickerEl.setAttribute('data-rating', String(val));
                btns.forEach((b) => {
                    b.classList.toggle('active', Number(b.getAttribute('data-val')) <= val);
                });
            }
            btns.forEach((b) => {
                b.addEventListener('click', () => paint(Number(b.getAttribute('data-val'))));
            });
            paint(Number(pickerEl.getAttribute('data-rating') || 5));
        }

        function updateStats(formattedAvg, totalCount) {
            const dAvg = document.getElementById('svcDetailAvgText');
            const dCnt = document.getElementById('svcDetailCountText');
            const tCnt = document.getElementById('svcTabReviewCount');
            const sAvg = document.getElementById('svcReviewSummaryAvg');
            const sCnt = document.getElementById('svcReviewSummaryCount');
            if (dAvg) dAvg.textContent = formattedAvg;
            if (dCnt) dCnt.textContent = String(totalCount);
            if (tCnt) tCnt.textContent = '(' + totalCount + ')';
            if (sAvg) sAvg.textContent = formattedAvg;
            if (sCnt) sCnt.textContent = String(totalCount);
        }

        function showFormAlert(el, message) {
            if (!el) return;
            if (!message) {
                el.hidden = true;
                el.textContent = '';
                return;
            }
            el.hidden = false;
            el.textContent = message;
        }

        function renderStars(count) {
            let html = '';
            for (let i = 1; i <= 5; i++) {
                html += '<span class="svc-star-icon ' + (i <= count ? 'is-on' : 'is-off') + '" aria-hidden="true">\u2605</span>';
            }
            return html;
        }

        function renderPagination(data) {
            if (!pagEl) return;
            if (!data || data.totalPages <= 1) {
                pagEl.hidden = true;
                pagEl.innerHTML = '';
                return;
            }
            pagEl.hidden = false;
            const firstLabel = escapeHtml(t('tickets.pageFirst', '\u0110\u1ea7u'));
            const lastLabel = escapeHtml(t('tickets.pageLast', 'Cu\u1ed1i'));
            let html = '<button type="button" class="svc-page-edge ' + (data.page <= 1 ? 'disabled' : '') + '" data-rpage="1">' + firstLabel + '</button>';
            if (data.startPage > 1) {
                html += '<span class="svc-page-ellipsis">...</span>';
            }
            for (let p = data.startPage; p <= data.endPage; p++) {
                html += '<button type="button" class="svc-page-num ' + (p === data.page ? 'active' : '') + '" data-rpage="' + p + '">' + p + '</button>';
            }
            if (data.endPage < data.totalPages) {
                html += '<span class="svc-page-ellipsis">...</span>';
            }
            html += '<button type="button" class="svc-page-edge ' + (data.page >= data.totalPages ? 'disabled' : '') + '" data-rpage="' + data.totalPages + '">' + lastLabel + '</button>';
            pagEl.innerHTML = html;
        }

        function renderReviews(data) {
            if (!listEl) return;
            const items = Array.isArray(data && data.items) ? data.items : [];
            if (!items.length) {
                listEl.innerHTML =
                    '<div class="svc-review-empty">' +
                    '<i class="ti ti-message-circle-off"></i>' +
                    '<p>' + escapeHtml(t('reviews.empty', 'Ch\u01b0a c\u00f3 \u0111\u00e1nh gi\u00e1 n\u00e0o cho phim n\u00e0y. H\u00e3y l\u00e0 ng\u01b0\u1eddi \u0111\u1ea7u ti\u00ean chia s\u1ebb c\u1ea3m nh\u1eadn!')) + '</p>' +
                    '</div>';
                renderPagination(data);
                return;
            }

            const anonName = t('reviews.anonymousUser', 'Kh\u00e1n gi\u1ea3 \u1ea9n danh');
            const youLabel = t('reviews.youTag', '(B\u1ea1n)');
            const verifiedLabel = t('reviews.verifiedBadge', '\u0110\u00e3 mua v\u00e9');
            const helpfulLabel = t('reviews.helpfulBtn', 'H\u1eefu \u00edch');
            const editedLabel = t('reviews.editedTag', '\u0110\u00e3 ch\u1ec9nh s\u1eeda');
            const editBtnLabel = t('reviews.editBtn', 'S\u1eeda');
            const delBtnLabel = t('reviews.deleteBtn', 'X\u00f3a');
            const saveBtnLabel = t('reviews.saveBtn', 'L\u01b0u thay \u0111\u1ed5i');
            const cancelBtnLabel = t('reviews.cancelBtn', 'H\u1ee7y');
            const anonCheckLabel = t('reviews.anonymousLabel', '\u0110\u0103ng \u1ea9n danh (che t\u00ean)');

            listEl.innerHTML = items.map((r) => {
                const roleBadge = r.displayRole
                    ? '<span class="svc-review-role-tag">' + escapeHtml(r.displayRole) + '</span>'
                    : '';
                const verifiedBadge = r.verifiedViewer
                    ? '<span class="svc-verified-badge"><i class="ti ti-circle-check"></i> ' + escapeHtml(verifiedLabel) + '</span>'
                    : '';
                const nameHtml = r.anonymous
                    ? '<span class="svc-review-author is-anon"><i class="ti ti-eye-off"></i> ' + escapeHtml(anonName) + '</span>' + roleBadge + verifiedBadge
                    : '<span class="svc-review-author">' + escapeHtml(r.displayName) + '</span>' + roleBadge + verifiedBadge;
                const ownerBadge = r.isOwner ? '<span class="svc-review-you-tag">' + escapeHtml(youLabel) + '</span>' : '';
                const editedBadge = r.updatedAt ? '<span class="svc-review-edited">(' + escapeHtml(editedLabel) + ')</span>' : '';
                const likeBtnHtml =
                    '<button type="button" class="svc-review-like-btn ' + (r.likedByMe ? 'is-liked' : '') + '" data-rid="' + r.reviewId + '">' +
                        '<i class="ti ti-thumb-up"></i> <span>' + escapeHtml(helpfulLabel) + '</span> (<span class="svc-like-cnt">' + Number(r.likeCount || 0) + '</span>)' +
                    '</button>';
                const actionsHtml =
                    '<div class="svc-review-actions">' +
                        likeBtnHtml +
                        (r.canEdit ? '<button type="button" class="svc-review-act-btn svc-rev-edit-trigger" data-rid="' + r.reviewId + '"><i class="ti ti-edit"></i> ' + escapeHtml(editBtnLabel) + '</button>' : '') +
                        (r.canDelete ? '<button type="button" class="svc-review-act-btn is-danger svc-rev-delete-trigger" data-rid="' + r.reviewId + '"><i class="ti ti-trash"></i> ' + escapeHtml(delBtnLabel) + '</button>' : '') +
                    '</div>';

                let starPickers = '';
                for (let i = 1; i <= 5; i++) {
                    starPickers += '<button type="button" class="svc-star-btn ' + (i <= r.rating ? 'active' : '') + '" data-val="' + i + '"><span class="svc-star-icon" aria-hidden="true">\u2605</span></button>';
                }

                return (
                    '<article class="svc-review-card" data-rid="' + r.reviewId + '">' +
                        '<div class="svc-review-card-head">' +
                            '<div class="svc-review-user-meta">' + nameHtml + ownerBadge + '</div>' +
                            '<div class="svc-review-stars-display">' + renderStars(r.rating) + '</div>' +
                        '</div>' +
                        '<p class="svc-review-comment-text">' + escapeHtml(r.comment) + '</p>' +
                        '<div class="svc-review-card-foot">' +
                            '<span class="svc-review-time">' + escapeHtml(r.createdAt) + ' ' + editedBadge + '</span>' +
                            actionsHtml +
                        '</div>' +
                        (r.canEdit
                            ? '<form class="svc-review-edit-box" data-rid="' + r.reviewId + '" hidden>' +
                                '<div class="svc-review-form-top">' +
                                    '<div class="svc-star-picker" data-rating="' + r.rating + '">' +
                                        '<div class="svc-star-buttons">' + starPickers + '</div>' +
                                    '</div>' +
                                    '<label class="svc-anon-toggle">' +
                                        '<input type="checkbox" class="svc-edit-anon" ' + (r.anonymous ? 'checked' : '') + '>' +
                                        '<span>' + escapeHtml(anonCheckLabel) + '</span>' +
                                    '</label>' +
                                '</div>' +
                                '<textarea class="svc-review-textarea svc-edit-comment" rows="3" maxlength="1000">' + escapeHtml(r.comment) + '</textarea>' +
                                '<div class="svc-review-alert svc-edit-alert" hidden></div>' +
                                '<div class="svc-review-edit-actions">' +
                                    '<button type="button" class="svc-btn-ghost svc-edit-cancel">' + escapeHtml(cancelBtnLabel) + '</button>' +
                                    '<button type="submit" class="svc-btn-primary svc-edit-save">' + escapeHtml(saveBtnLabel) + '</button>' +
                                '</div>' +
                              '</form>'
                            : '') +
                    '</article>'
                );
            }).join('');

            listEl.querySelectorAll('.svc-review-edit-box .svc-star-picker').forEach(bindStarPicker);
            renderPagination(data);
        }

        function syncWriteEligibility(data) {
            if (!isLoggedIn || !form) return;
            const eligible = data && data.canWriteReview !== false;
            if (commentEl) commentEl.disabled = !eligible;
            if (submitBtn) submitBtn.disabled = !eligible;
            if (anonEl) anonEl.disabled = !eligible;
            if (!eligible) {
                const reason = data ? data.reviewBlockReason : 'NO_TICKET';
                let msg;
                if (reason === 'WAITING_SHOWTIME') {
                    msg = t('reviews.waitShowtimeEnd',
                        'B\u1ea1n \u0111\u00e3 mua v\u00e9 phim n\u00e0y! T\u00ednh n\u0103ng \u0111\u00e1nh gi\u00e1 s\u1ebd m\u1edf sau khi su\u1ea5t chi\u1ebfu k\u1ebft th\u00fac ({time}).')
                        .replace('{time}', (data && data.eligibleAfter) ? data.eligibleAfter : '');
                } else if (reason === 'WAITING_CHECKIN') {
                    msg = t('reviews.waitStaffCheckin',
                        'V\u00e9 c\u1ee7a b\u1ea1n ch\u01b0a \u0111\u01b0\u1ee3c nh\u00e2n vi\u00ean so\u00e1t v\u00e0o r\u1ea1p. B\u1ea1n ch\u1ec9 c\u00f3 th\u1ec3 \u0111\u00e1nh gi\u00e1 sau khi \u0111\u00e3 so\u00e1t v\u00e9 v\u00e0 xem xong phim.');
                } else {
                    msg = t('reviews.verifiedViewerOnly',
                        'Ch\u1ec9 t\u00e0i kho\u1ea3n \u0111\u00e3 so\u00e1t v\u00e9 v\u00e0o r\u1ea1p v\u00e0 xem xong phim n\u00e0y m\u1edbi \u0111\u01b0\u1ee3c vi\u1ebft \u0111\u00e1nh gi\u00e1.');
                }
                showFormAlert(alertEl, msg);
            } else {
                showFormAlert(alertEl, '');
            }
        }

        function loadReviews(page) {
            const targetPage = page || 1;
            fetch(ctx + '/api/reviews?movieId=' + encodeURIComponent(movieId) + '&page=' + targetPage + '&_t=' + Date.now(), {
                credentials: 'same-origin',
                cache: 'no-store'
            })
                .then((res) => res.json())
                .then((data) => {
                    if (data && data.success) {
                        currentPage = data.page || 1;
                        lastReviewData = data;
                        updateStats(data.formattedAvgRating, data.totalCount);
                        syncWriteEligibility(data);
                        renderReviews(data);
                    }
                })
                .catch(() => {});
        }

        window.addEventListener('svc:langChanged', () => {
            if (lastReviewData) {
                syncWriteEligibility(lastReviewData);
                renderReviews(lastReviewData);
            }
        });

        bindStarPicker(createPicker);

        if (commentEl && charCountEl) {
            commentEl.addEventListener('input', () => {
                charCountEl.textContent = commentEl.value.length + ' / 1000';
            });
        }

        function openLoginModal() {
            const loginTrigger = document.querySelector('[data-open-auth="login"]');
            if (loginTrigger) {
                loginTrigger.click();
            }
        }

        if (form) {
            if (!isLoggedIn) {
                const requireLogin = (e) => {
                    e.preventDefault();
                    e.stopPropagation();
                    if (e.target && typeof e.target.blur === 'function') {
                        e.target.blur();
                    }
                    openLoginModal();
                };
                form.addEventListener('click', requireLogin, true);
                form.addEventListener('focusin', requireLogin, true);
                form.addEventListener('submit', requireLogin, true);
            } else {
                form.addEventListener('submit', async (e) => {
                    e.preventDefault();
                    showFormAlert(alertEl, '');
                    const rating = Number(createPicker ? createPicker.getAttribute('data-rating') : 5);
                    const comment = (commentEl ? commentEl.value : '').trim();
                    const isAnon = Boolean(anonEl && anonEl.checked);

                    if (comment.length < 3) {
                        showFormAlert(alertEl, t('reviews.errMinLen', 'N\u1ed9i dung \u0111\u00e1nh gi\u00e1 ph\u1ea3i c\u00f3 \u00edt nh\u1ea5t 3 k\u00fd t\u1ef1.'));
                        return;
                    }

                    if (submitBtn) submitBtn.disabled = true;
                    try {
                        const body = new URLSearchParams({
                            movieId: movieId,
                            rating: String(rating),
                            comment: comment,
                            isAnonymous: String(isAnon)
                        });
                        const res = await fetch(ctx + '/api/reviews/create', {
                            method: 'POST',
                            headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
                            credentials: 'same-origin',
                            body: body.toString()
                        });
                        const data = await res.json();
                        if (!data.success) {
                            showFormAlert(alertEl, data.message || t('common.networkError', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.'));
                        } else {
                            if (commentEl) commentEl.value = '';
                            if (charCountEl) charCountEl.textContent = '0 / 1000';
                            if (anonEl) anonEl.checked = false;
                            updateStats(data.formattedAvgRating, data.totalCount);
                            loadReviews(1);
                        }
                    } catch (err) {
                        showFormAlert(alertEl, t('common.networkError', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.'));
                    } finally {
                        if (submitBtn) submitBtn.disabled = false;
                    }
                });
            }
        }

        if (listEl) {
            listEl.addEventListener('click', (e) => {
                const likeBtn = e.target.closest('.svc-review-like-btn');
                if (likeBtn) {
                    const rid = likeBtn.getAttribute('data-rid');
                    if (!isLoggedIn) {
                        openLoginModal();
                        return;
                    }
                    fetch(ctx + '/api/reviews/like', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
                        credentials: 'same-origin',
                        body: new URLSearchParams({ reviewId: rid }).toString()
                    })
                        .then((r) => r.json())
                        .then((d) => {
                            if (d && d.success) {
                                likeBtn.classList.toggle('is-liked', Boolean(d.liked));
                                const cnt = likeBtn.querySelector('.svc-like-cnt');
                                if (cnt) cnt.textContent = String(d.likeCount || 0);
                            }
                        })
                        .catch(() => {});
                    return;
                }

                const editBtn = e.target.closest('.svc-rev-edit-trigger');
                if (editBtn) {
                    const card = editBtn.closest('.svc-review-card');
                    const box = card ? card.querySelector('.svc-review-edit-box') : null;
                    if (box) box.hidden = !box.hidden;
                    return;
                }

                const cancelBtn = e.target.closest('.svc-edit-cancel');
                if (cancelBtn) {
                    const box = cancelBtn.closest('.svc-review-edit-box');
                    if (box) box.hidden = true;
                    return;
                }

                const delBtn = e.target.closest('.svc-rev-delete-trigger');
                if (delBtn) {
                    const rid = delBtn.getAttribute('data-rid');
                    const title = t('reviews.deleteConfirmTitle', 'X\u00f3a \u0111\u00e1nh gi\u00e1 n\u00e0y?');
                    const text = t('reviews.deleteConfirmText', 'B\u1ea1n c\u00f3 ch\u1eafc ch\u1eafn mu\u1ed1n x\u00f3a b\u00ecnh lu\u1eadn n\u00e0y kh\u00f4ng?');
                    const yesBtn = t('reviews.deleteConfirmYes', '\u0110\u1ed3ng \u00fd x\u00f3a');
                    const noBtn = t('reviews.cancelBtn', 'H\u1ee7y');

                    const performDelete = async () => {
                        try {
                            const body = new URLSearchParams({ reviewId: rid });
                            const res = await fetch(ctx + '/api/reviews/delete', {
                                method: 'POST',
                                headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
                                credentials: 'same-origin',
                                body: body.toString()
                            });
                            const data = await res.json();
                            if (data.success) {
                                updateStats(data.formattedAvgRating, data.totalCount);
                                loadReviews(currentPage);
                            }
                        } catch (err) {
                            // Ignore network failure
                        }
                    };

                    if (typeof window.Swal !== 'undefined') {
                        window.Swal.fire({
                            icon: 'warning',
                            title: title,
                            text: text,
                            showCancelButton: true,
                            confirmButtonText: yesBtn,
                            cancelButtonText: noBtn,
                            confirmButtonColor: '#e11d48',
                            cancelButtonColor: '#374151',
                            background: '#141824',
                            color: '#f3f4f6',
                            reverseButtons: true
                        }).then((result) => {
                            if (result.isConfirmed) performDelete();
                        });
                    } else if (window.confirm(text)) {
                        performDelete();
                    }
                }
            });

            listEl.addEventListener('submit', async (e) => {
                const editForm = e.target.closest('.svc-review-edit-box');
                if (!editForm) return;
                e.preventDefault();

                const rid = editForm.getAttribute('data-rid');
                const picker = editForm.querySelector('.svc-star-picker');
                const rating = Number(picker ? picker.getAttribute('data-rating') : 5);
                const commentInp = editForm.querySelector('.svc-edit-comment');
                const anonInp = editForm.querySelector('.svc-edit-anon');
                const errBox = editForm.querySelector('.svc-edit-alert');
                const comment = (commentInp ? commentInp.value : '').trim();

                showFormAlert(errBox, '');
                if (comment.length < 3) {
                    showFormAlert(errBox, t('reviews.errMinLen', 'N\u1ed9i dung \u0111\u00e1nh gi\u00e1 ph\u1ea3i c\u00f3 \u00edt nh\u1ea5t 3 k\u00fd t\u1ef1.'));
                    return;
                }

                try {
                    const body = new URLSearchParams({
                        reviewId: rid,
                        rating: String(rating),
                        comment: comment,
                        isAnonymous: String(Boolean(anonInp && anonInp.checked))
                    });
                    const res = await fetch(ctx + '/api/reviews/update', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
                        credentials: 'same-origin',
                        body: body.toString()
                    });
                    const data = await res.json();
                    if (!data.success) {
                        showFormAlert(errBox, data.message || t('common.networkError', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.'));
                    } else {
                        updateStats(data.formattedAvgRating, data.totalCount);
                        loadReviews(currentPage);
                    }
                } catch (err) {
                    showFormAlert(errBox, t('common.networkError', 'L\u1ed7i k\u1ebft n\u1ed1i m\u00e1y ch\u1ee7.'));
                }
            });
        }

        if (pagEl) {
            pagEl.addEventListener('click', (e) => {
                const btn = e.target.closest('[data-rpage]');
                if (!btn || btn.classList.contains('disabled')) return;
                const p = Number(btn.getAttribute('data-rpage'));
                if (p > 0) loadReviews(p);
            });
        }

        window.addEventListener('svc:lang-changed', () => loadReviews(currentPage));
        window.addEventListener('pageshow', (e) => {
            if (e.persisted) {
                loadReviews(currentPage);
            }
        });
        loadReviews(1);
    }

    document.addEventListener('DOMContentLoaded', () => {
        setupTabs();
        setupPosterMagnifier();
        setupGalleryLightbox();
        setupMovieReviews();
    });
})();
