<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SVC E-Ticket #<c:out value="${booking.bookingCode}"/></title>
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;600;700;800&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { box-sizing: border-box; }
        body {
            margin: 0;
            padding: 32px 16px;
            background: #0b0d13;
            color: #111827;
            font-family: 'Be Vietnam Pro', sans-serif;
        }
        .ticket-toolbar {
            max-width: 680px;
            margin: 0 auto 18px;
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .tb-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            height: 40px;
            padding: 0 16px;
            border-radius: 8px;
            border: none;
            font-weight: 700;
            font-size: 14px;
            line-height: 1;
            white-space: nowrap;
            cursor: pointer;
            text-decoration: none;
            font-family: inherit;
        }
        .tb-btn-gold { background: #f5b731; color: #111827; }
        .tb-btn-dark { background: #1f2937; color: #f9fafb; }
        .tb-btn-lang { background: rgba(245, 183, 49, 0.14); color: #f5b731; border: 1px solid rgba(245, 183, 49, 0.45); }
        .ticket-sheet {
            max-width: 680px;
            margin: 0 auto;
            background: #ffffff;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.5);
        }
        .ticket-head {
            background: #111827;
            color: #ffffff;
            padding: 22px 28px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 4px solid #f5b731;
        }
        .ticket-brand { font-size: 20px; font-weight: 800; color: #f5b731; }
        .ticket-code { font-size: 16px; font-weight: 800; letter-spacing: 0.05em; }
        .ticket-body {
            padding: 26px 28px;
            display: grid;
            grid-template-columns: 1fr 170px;
            gap: 24px;
            align-items: center;
        }
        .ticket-body > div { min-width: 0; }
        .ticket-movie { margin: 0 0 14px; font-size: 22px; font-weight: 800; color: #111827; }
        .ticket-row {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 14px;
            padding: 8px 0;
            border-bottom: 1px dashed #e5e7eb;
            font-size: 14px;
        }
        .ticket-row span { color: #6b7280; flex-shrink: 0; }
        .ticket-row strong { color: #111827; text-align: right; word-break: break-word; }
        .ticket-qr { text-align: center; }
        .ticket-qr img { width: 150px; height: 150px; border: 1px solid #e5e7eb; padding: 6px; border-radius: 10px; }
        .ticket-qr p { margin: 6px 0 0; font-size: 11px; color: #6b7280; }
        .ticket-foot {
            background: #f9fafb;
            padding: 14px 28px;
            font-size: 12px;
            color: #6b7280;
            display: flex;
            justify-content: space-between;
            gap: 10px;
            border-top: 1px solid #e5e7eb;
        }
        @media (max-width: 600px) {
            body { padding: 16px 12px; }
            .ticket-toolbar {
                display: grid;
                grid-template-columns: 1fr 1fr auto;
                gap: 8px;
                align-items: stretch;
            }
            .tb-btn {
                width: 100%;
                height: 40px;
                padding: 0 12px;
                font-size: 13px;
            }
            .tb-btn-gold { grid-column: 1 / -1; grid-row: 1; }
            .tb-btn-print { grid-column: 1; grid-row: 2; }
            .tb-btn-back { grid-column: 2; grid-row: 2; }
            .tb-btn-lang { grid-column: 3; grid-row: 2; min-width: 54px; padding: 0 12px; }
            .ticket-head { padding: 16px; flex-direction: column; align-items: flex-start; gap: 6px; }
            .ticket-brand { font-size: 17px; }
            .ticket-code { font-size: 15px; }
            .ticket-body { padding: 18px 16px; grid-template-columns: 1fr; gap: 16px; }
            .ticket-movie { font-size: 18px; }
            .ticket-row { font-size: 13px; gap: 10px; }
            .ticket-qr { padding-top: 14px; border-top: 1px dashed #e5e7eb; display: flex; flex-direction: column; align-items: center; }
            .ticket-foot { padding: 12px 16px; flex-direction: column; align-items: flex-start; gap: 4px; }
        }
        @media print {
            body { background: #fff; padding: 0; }
            .ticket-toolbar { display: none; }
            .ticket-sheet { box-shadow: none; border: 1px solid #d1d5db; }
        }
    </style>
</head>
<body>
<div class="ticket-toolbar">
    <button type="button" class="tb-btn tb-btn-lang" id="svcPdfLangToggle">EN</button>
    <button type="button" class="tb-btn tb-btn-gold" id="svcDownloadPdfBtn" data-t="downloadBtn">Tải vé PDF</button>
    <button type="button" class="tb-btn tb-btn-dark tb-btn-print" onclick="window.print()" data-t="printBtn">In vé</button>
    <a href="${pageContext.request.contextPath}/account?tab=tickets" class="tb-btn tb-btn-dark tb-btn-back" data-t="backBtn">Quay lại</a>
</div>

<div class="ticket-sheet" id="svcTicketSheet">
    <div class="ticket-head">
        <div>
            <div class="ticket-brand">STARLIGHT VIEW CINEMA</div>
            <div style="font-size: 12px; color: #9ca3af;" data-t="subtitle">VÉ XEM PHIM ĐIỆN TỬ · E-TICKET</div>
        </div>
        <div class="ticket-code">#<c:out value="${booking.bookingCode}"/></div>
    </div>

    <div class="ticket-body">
        <div>
            <h1 class="ticket-movie" id="svcTicketMovieTitle"
                data-vi="<c:out value='${booking.movieTitle}'/>"
                data-en="<c:out value='${booking.movieEnTitle}'/>"><c:out value="${booking.movieTitle}"/></h1>
            <div class="ticket-row">
                <span data-t="showtimeLabel">Suất chiếu</span>
                <strong><c:out value="${booking.formattedStartTime}"/> - <fmt:formatDate value="${booking.showDate}" pattern="dd/MM/yyyy"/></strong>
            </div>
            <div class="ticket-row">
                <span data-t="roomLabel">Phòng chiếu</span>
                <strong id="svcTicketRoomName" data-vi="<c:out value='${booking.roomName}'/>"><c:out value="${booking.roomName}"/></strong>
            </div>
            <div class="ticket-row">
                <span data-t="seatsLabel">Ghế</span>
                <strong><c:out value="${booking.seatLabels}"/></strong>
            </div>
            <c:if test="${not empty booking.comboSummary}">
                <div class="ticket-row">
                    <span data-t="comboLabel">Bắp nước</span>
                    <strong><c:out value="${booking.comboSummary}"/></strong>
                </div>
            </c:if>
            <div class="ticket-row" style="border-bottom: none; padding-top: 12px;">
                <span><span data-t="totalLabel">Tổng thanh toán</span> (<c:out value="${booking.paymentMethod}"/>)</span>
                <strong style="font-size: 18px; color: #b45309;">
                    <fmt:formatNumber value="${booking.totalAmount}" type="number" groupingUsed="true"/>đ
                </strong>
            </div>
        </div>
        <div class="ticket-qr">
            <img src="https://api.qrserver.com/v1/create-qr-code/?size=160x160&data=SVC-TICKET-<c:out value='${booking.bookingCode}'/>"
                 alt="Ticket QR" crossorigin="anonymous">
            <p data-t="qrHint">Quét mã tại cổng soát vé</p>
        </div>
    </div>

    <div class="ticket-foot">
        <span><span data-t="bookedAt">Đặt lúc:</span> <fmt:formatDate value="${booking.bookingTime}" pattern="dd/MM/yyyy HH:mm"/></span>
        <span data-t="statusPaid">Trạng thái: ĐÃ THANH TOÁN</span>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
<script>
    (function () {
        var dict = {
            vi: {
                downloadBtn: 'Tải vé PDF',
                printBtn: 'In vé',
                backBtn: 'Quay lại',
                subtitle: 'VÉ XEM PHIM ĐIỆN TỬ · E-TICKET',
                showtimeLabel: 'Suất chiếu',
                roomLabel: 'Phòng chiếu',
                seatsLabel: 'Ghế',
                comboLabel: 'Bắp nước',
                totalLabel: 'Tổng thanh toán',
                qrHint: 'Quét mã tại cổng soát vé',
                bookedAt: 'Đặt lúc:',
                statusPaid: 'Trạng thái: ĐÃ THANH TOÁN'
            },
            en: {
                downloadBtn: 'Download PDF',
                printBtn: 'Print Ticket',
                backBtn: 'Back',
                subtitle: 'DIGITAL MOVIE TICKET · E-TICKET',
                showtimeLabel: 'Showtime',
                roomLabel: 'Screening Room',
                seatsLabel: 'Seats',
                comboLabel: 'Popcorn & Drinks',
                totalLabel: 'Total Paid',
                qrHint: 'Scan at ticket gate',
                bookedAt: 'Booked at:',
                statusPaid: 'Status: PAID'
            }
        };

        function detectLang() {
            try {
                var ls = localStorage.getItem('svc_lang');
                if (ls === 'en' || ls === 'vi') return ls;
            } catch (e) {}
            var m = document.cookie.match(/(?:^|;\s*)svc_lang=(en|vi)/i);
            return m ? m[1].toLowerCase() : 'vi';
        }

        var lang = detectLang();
        function applyLang(l) {
            lang = l === 'en' ? 'en' : 'vi';
            document.documentElement.lang = lang;
            var d = dict[lang];
            document.querySelectorAll('[data-t]').forEach(function (el) {
                var k = el.getAttribute('data-t');
                if (d[k]) el.textContent = d[k];
            });
            var titleEl = document.getElementById('svcTicketMovieTitle');
            if (titleEl) {
                titleEl.textContent = titleEl.getAttribute(lang === 'en' ? 'data-en' : 'data-vi') || titleEl.textContent;
            }
            var roomEl = document.getElementById('svcTicketRoomName');
            if (roomEl) {
                var rVi = roomEl.getAttribute('data-vi') || roomEl.textContent;
                if (lang === 'en') {
                    var norm = typeof rVi.normalize === 'function' ? rVi.normalize('NFC') : rVi;
                    roomEl.textContent = norm.replace(/Ph\u00f2ng chi\u1ebfu s\u1ed1\s*/gi, 'Screening Room ').replace(/Ph\u00f2ng\s*/gi, 'Room ');
                } else {
                    roomEl.textContent = rVi;
                }
            }
            var toggleBtn = document.getElementById('svcPdfLangToggle');
            if (toggleBtn) toggleBtn.textContent = lang === 'en' ? 'VI' : 'EN';
        }

        applyLang(lang);
        var toggleBtn = document.getElementById('svcPdfLangToggle');
        if (toggleBtn) {
            toggleBtn.addEventListener('click', function () {
                var next = lang === 'en' ? 'vi' : 'en';
                try {
                    localStorage.setItem('svc_lang', next);
                    document.cookie = 'svc_lang=' + next + ';path=/;max-age=31536000;SameSite=Lax';
                } catch (e) {}
                applyLang(next);
            });
        }

        document.getElementById('svcDownloadPdfBtn').addEventListener('click', function () {
            var el = document.getElementById('svcTicketSheet');
            if (typeof html2pdf !== 'undefined') {
                html2pdf().set({
                    margin: 10,
                    filename: 'SVC-Ticket-${booking.bookingCode}.pdf',
                    image: { type: 'jpeg', quality: 0.98 },
                    html2canvas: { scale: 2, useCORS: true },
                    jsPDF: { unit: 'mm', format: 'a4', orientation: 'portrait' }
                }).from(el).save();
            } else {
                window.print();
            }
        });
    })();
</script>
</body>
</html>
