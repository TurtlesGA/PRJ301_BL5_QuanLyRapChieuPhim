# PRJ301_BL5_QuanLyRapChieuPhim — Starlight View Cinema (SVC)

<p align="left">
  <img src="https://img.shields.io/badge/Project-Starlight%20View%20Cinema%20(SVC)-f5b731?style=flat-square" alt="SVC" />
  <img src="https://img.shields.io/badge/Java-17-orange?style=flat-square&logo=openjdk" alt="Java 17" />
  <img src="https://img.shields.io/badge/Jakarta%20EE-10%20(Servlet%206.0)-red?style=flat-square&logo=apachetomcat" alt="Jakarta EE 10" />
  <img src="https://img.shields.io/badge/Server-Apache%20Tomcat%2010.1%2B-blue?style=flat-square&logo=apachetomcat" alt="Tomcat 10.1+" />
  <img src="https://img.shields.io/badge/Database-SQL%20Server-0078D4?style=flat-square&logo=microsoftsqlserver" alt="SQL Server" />
  <img src="https://img.shields.io/badge/i18n-JSON%20(VI%20%2F%20EN)-10b981?style=flat-square" alt="i18n" />
  <img src="https://img.shields.io/badge/Responsive-320px%20%E2%86%92%201920px-3b82f6?style=flat-square" alt="Responsive" />
  <img src="https://img.shields.io/badge/UI-Dark%20Cinema%20Theme-0b0d13?style=flat-square" alt="Dark Cinema UI" />
</p>

Hệ thống Website Rạp Chiếu Phim **Starlight View Cinema (SVC)** được xây dựng trên nền tảng **Java Web (Jakarta Servlet 6.0 - JSP - JDBC - JSON)** theo mô hình **MVC (Model - View - Controller)** kết hợp **DAO Pattern & Service Layer**, giao diện tối chuẩn điện ảnh, song ngữ **VI / EN** toàn diện và tối ưu responsive từ mobile (`320px`) tới desktop (`1920px`).

---

## Tổng Quan Tính Năng Đã Hoàn Thiện

### 1. Sảnh Chính, Danh Mục Phim & Tìm Kiếm (`/StarlightViewCinemaPRJ301`, `/movies`)
- **Hero Banner Carousel (Desktop) & Coverflow Poster Hero (Mobile `<= 768px`)**: Hiển thị backdrop phim, điểm đánh giá sao trung bình + tổng số lượt bình luận, nhãn phân loại độ tuổi (`P`, `K`, `T13`, `T16`, `T18`), nút Mua Vé, Xem Chi Tiết và nút **Quan tâm phim (Watchlist)**.
- **Phim Đang Chiếu & Phim Sắp Chiếu**: Bố cục **2 cột trên mobile**, tải toàn bộ danh sách phim, kèm bộ đếm ngược tự động (`Ngày : Giờ : Phút : Giây` — `countdown.js`) cho phim sắp chiếu.
- **Tìm kiếm & Bộ lọc chính xác**: Tìm kiếm theo tên phim, lọc theo trạng thái (`NOW_SHOWING` / `COMING_SOON`), thể loại, định dạng (`2D`, `3D`, `IMAX`, `4DX`) và phân loại độ tuổi.
- **Cảnh báo xác nhận độ tuổi (`age-warning.js`)**: Hiển thị xác nhận độ tuổi khi khách đặt vé các phim giới hạn (`T13`, `T16`, `T18`).

### 2. Chi Tiết Phim, Đánh Giá & Watchlist (`/movie-detail`, `/reviews/*`, `/watchlist/*`)
- **Thông tin đa phương tiện**: Kính lúp phóng to Poster, tab **Nội dung**, **Trailer** (tự dừng khi chuyển tab & giữ nguyên vị trí phát), **Gallery Lightbox (Zoom 2×)**, **Diễn viên**.
- **Hệ thống Đánh giá (Review CRUD)**:
  - Chấm 1–5 sao, tùy chọn **ẩn danh**, nút **Hữu ích (Like)** (`ReviewLikes`).
  - **Bộ lọc từ cấm (`ProfanityFilterService` + `BannedWords`)**: Chặn từ ngữ/ký tự nhạy cảm chặt chẽ.
  - **Verified Viewer + Bảo vệ 3 lớp**: Chỉ tài khoản đã mua vé xem phim đó (sau khi suất chiếu kết thúc) mới được viết đánh giá; chặn lách luật hủy vé trước giờ chiếu để giữ review.
  - **Phân quyền hiển thị vai trò**: Guest/Customer xem được mọi đánh giá nhưng ẩn nhãn role; Staff/Admin thấy đầy đủ badge vai trò.
- **Danh sách phim quan tâm (`MovieWatchlist`)**: Lưu/gỡ nhanh qua icon trái tim ở Trang chủ, Banner, Chi tiết phim và quản lý trong tab `Phim Quan Tâm`.

### 3. Luồng Đặt Vé Xem Phim Trọn Vẹn (`/booking/*`, `/booking/seat-locks`)
`Chọn Phim` → `Chọn Suất Chiếu` → `Chọn Ghế` → `Chọn Bắp Nước (Combo)` → `Thanh Toán & Chọn PTTT` → `Quét Mã QR (10:00)` → `Kết Quả & Tải Vé PDF`
- **Quy tắc ghế rạp chuẩn VN**: Tối đa 10 ghế/giao dịch, kiểm tra không để trống 1 ghế lẻ giữa hàng, hủy ghế theo đúng thứ tự liền kề.
- **Khóa ghế tạm thời (`SeatLocks`) & Đồng hồ đếm ngược 10:00**: Giữ ghế tạm thời trong CSDL theo phiên, ngăn 2 người đặt trùng cùng 1 ghế; background job `BookingCleanupListener` tự động hủy đơn `PENDING` quá hạn và giải phóng ghế.
- **Cấu hình Giá Vé Động (`PricingRules` + `PricingService`)**: Tự động tính phụ thu/giảm giá theo suất sớm (< 10h), suất khuya (≥ 22h), ngày thường (T2–T5) vs cuối tuần, và đối tượng U22/HSSV.
- **Vé Điện Tử PDF (`/booking/ticket-pdf`)**: Xuất vé PDF có mã QR qua `html2pdf.js`, hỗ trợ in trực tiếp, song ngữ VI/EN và responsive mobile.

### 4. Luồng Đặt Bắp Nước (Combo) Độc Lập (`/combos/*`)
- Cho phép đặt riêng bắp nước không cần mua vé (tối đa 8 mỗi món/combo/đơn): `Chọn Combo` → `Xác nhận & PTTT` → `Quét Mã QR` → `Mã nhận tại quầy (#FNB...)` → **Phiếu nhận Bắp Nước PDF có mã QR (`/combos/pdf`)**.
- Quản lý đơn bắp nước `PENDING` / `PAID` / `CANCELLED` trực tiếp trong tab **Vé Của Tôi** và **Lịch Sử Giao Dịch**.

### 5. Hệ Thống Rạp & Bản Đồ Tương Tác (`/theaters`)
- Chọn rạp theo 3 thành phố (**Hà Nội**, **Hồ Chí Minh**, **Hải Phòng**) với 8 chi nhánh và 10 phòng chiếu (`4×2D`, `3×3D`, `1×IMAX`, `2×4DX`).
- **Bản đồ tương tác Leaflet + OpenStreetMap**: Hỗ trợ kéo mượt bằng 1 ngón tay trên điện thoại, ghim vị trí rạp, kèm nút mở Google Maps chỉ đường.

### 6. Xác Thực, Bảo Mật & Cổng Thành Viên (`/auth/*`, `/account`)
- **Xác thực AJAX (`/auth/login`, `/auth/register`, `/auth/forgot-password`, `/auth/logout`)**:
  - Chống trùng tuyệt đối **Username**, **Email** và **Số điện thoại** (cả lúc Đăng ký lẫn Cập nhật tài khoản, kèm Filtered Unique Index `UX_Users_Phone` trong SQL Server).
  - **Chống Brute-Force & Session Fixation**: Nhập sai mật khẩu 5 lần tự khóa đăng nhập 60 giây (bộ đếm ngược động, khóa các nút chuyển tab trong lúc chờ) và gọi `request.changeSessionId()` khi đăng nhập thành công.
  - **Chống bấm đúp toàn hệ thống (`double-submit-guard.js`)**: Ngăn double-submit trên mọi form `POST` và form AJAX.
- **Trang Tài Khoản (`/account`)**: 4 tab (`Thông Tin Tài Khoản`, `Vé Của Tôi` phân trang 6 vé/trang + quản lý đơn chờ thanh toán, `Phim Quan Tâm`, `Lịch Sử Giao Dịch` tách lọc Vé / F&B phân trang 10 dòng/trang), tối ưu **giao diện mobile kiểu thẻ đơn hàng & thanh tab vuốt ngang**.

### 7. Trang Thông Tin Doanh Nghiệp, Song Ngữ & Trang Lỗi Tùy Chỉnh
- **10 trang thông tin (`/info?page=...`)**: Giới thiệu (lưới ảnh 3×3 + Lightbox Zoom/Pan), Tuyển dụng, Quy định ứng viên, Điều khoản chung, Điều khoản giao dịch, Chính sách thanh toán, Chính sách bảo mật, Quy định tại rạp, Đối tác, FAQ (đã lược bỏ hoàn toàn Gift Card).
- **Trang báo lỗi tùy chỉnh (`web.xml`)**: Đồng bộ giao diện tối SVC + tiếng Anh chuẩn cho `400`, `403`, `404`, `500` và `java.lang.Throwable`.
- **Song ngữ VI / EN toàn trang**: Đồng bộ tiêu đề phim, tên phòng chiếu (`Phòng chiếu số X` ↔ `Screening Room X`), bình luận, vé PDF và định dạng ngày chuẩn `dd/MM/yyyy`.

### Lộ trình phát triển tiếp theo (Planned)
- Phân hệ Quản trị (**Admin Dashboard**) và Nhân viên soát vé (**Staff Portal**).
- Tích điểm thành viên (**Loyalty Points**) và mã giảm giá (**Vouchers**).

---

## Công Nghệ Sử Dụng

- **Backend**: Java 17, Jakarta EE 10 / Servlet 6.0, JSP & JSTL 2.0, JDBC, Apache Tomcat 10.1+
- **Kiến trúc**: MVC + DAO Pattern + Service Layer + Background Listener (`BookingCleanupListener`)
- **Database**: Microsoft SQL Server (`StarlightViewCinemaDB`, `COLLATE Vietnamese_CI_AS`) — **22 bảng**
- **Frontend**: HTML5, Custom Dark Cinema CSS (`svc-theme.css`), Vanilla JS (ES6+), Tabler Icons, SweetAlert2, `html2pdf.js`, Leaflet + OpenStreetMap

---

## Cấu Trúc Dự Án Chính

```text
PRJ301_BL5_QuanLyRapChieuPhim/
├── database/
│   └── svc_cinema_db.sql              # Schema 22 bảng + seed đầy đủ (Users, Movies, Rooms, Seats, Showtimes, Combos, PricingRules, BannedWords...)
├── src/java/com/svc/
│   ├── context/DBContext.java         # Kết nối SQL Server (StarlightViewCinemaDB)
│   ├── filter/EncodingFilter.java     # UTF-8 Filter
│   ├── listener/BookingCleanupListener.java # Job nền tự động hủy đơn quá hạn
│   ├── service/                       # PricingService, ProfanityFilterService
│   ├── model/                         # 15 Models (User, Movie, Room, Seat, Showtime, Booking, Combo, ComboOrder, MovieReview, PricingRule...)
│   ├── dao/                           # 14 DAOs (UserDAO, MovieDAO, BookingDAO, SeatDAO, SeatLockDAO, ComboDAO, ComboOrderDAO, MovieReviewDAO, PricingRuleDAO, WatchlistDAO...)
│   └── controller/                    # 14 Controllers (Home, Movies, MovieDetail, Booking, SeatLock, StandaloneCombo, Review, Watchlist, Account, Theater, Info, Rule, ErrorPreview, auth/AuthController)
└── web/
    ├── assets/
    │   ├── css/svc-theme.css
    │   ├── i18n/{vi.json, en.json}
    │   ├── images/                    # svc-logo.jpg, payment/ (VietQR, MoMo, ZaloPay, VNPay...)
    │   └── js/                        # i18n, auth-modal, account, booking, countdown, age-warning, double-submit-guard, home, info, movie-detail, movies-filter, theaters
    └── WEB-INF/
        ├── web.xml                    # Servlet 6.0, EncodingFilter, custom error-page (400/403/404/500)
        └── views/
            ├── common/                # header.jsp, auth-modal.jsp, footer.jsp
            ├── booking/               # showtimes, seat-selection, combo-selection, checkout, payment-qr, booking-result, ticket-pdf, standalone-combos, standalone-combo-checkout, combo-qr, combo-result, combo-pdf
            ├── error/                 # 400.jsp, 403.jsp, 404.jsp, 500.jsp, error-view.jsp
            ├── info/                  # 10 trang thông tin doanh nghiệp song ngữ
            └── {home, movies, movie-detail, theaters, account, info}.jsp
```

---

## Hướng Dẫn Cài Đặt Cơ Sở Dữ Liệu

Chạy script duy nhất [database/svc_cinema_db.sql](database/svc_cinema_db.sql) trên Microsoft SQL Server (dùng `-I` để bật `QUOTED_IDENTIFIER` cho Filtered Unique Index và `-f 65001` cho UTF-8):

```powershell
sqlcmd -I -S localhost,1433 -U sa -P 123 -C -f 65001 -i "database\svc_cinema_db.sql"
```

Thông số kết nối mặc định trong [DBContext.java](src/java/com/svc/context/DBContext.java):
- Server: `localhost:1433` · Database: `StarlightViewCinemaDB` · User: `sa` · Password: `123`

---

## Tài Khoản Trải Nghiệm Mẫu

Hỗ trợ chọn nhanh qua hộp **Tài khoản Demo (1-Click)** trong modal Đăng nhập (cùng 15 tài khoản bổ sung trong `svc_cinema_db.sql`):

| Username | Email | SĐT | Mật khẩu | Vai trò |
|:---|:---|:---|:---|:---|
| `admin` | `admin@svc.vn` | `0901000111` | `123456` | `ADMIN` |
| `staff` | `staff@svc.vn` | `0902000222` | `123456` | `STAFF` |
| `customer` | `customer@svc.vn` | `0903000333` | `123456` | `CUSTOMER` |
| `thaoanh` | `thaoanh@svc.vn` | `0904000444` | `123456` | `CUSTOMER` |
| `quanghuy` | `quanghuy@svc.vn` | `0905000555` | `123456` | `CUSTOMER` |
| `minhtuan99` | `minhtuan99@gmail.com` | `0911000101` | `Tuan@2026` | `CUSTOMER` |

- **Mã OTP Quên mật khẩu mặc định**: `123456`.

---

## Hướng Dẫn Chạy Dự Án

> [!IMPORTANT]
> Yêu cầu **JDK 17** và **Apache Tomcat 10.1+** (Jakarta EE 10).

1. Mở project trong **Apache NetBeans** → gắn server **Apache Tomcat 10.1**.
2. Chuột phải project → **Clean and Build** → nhấn **Run (F6)**.
3. Truy cập: `http://localhost:8080/PRJ301_BL5_QuanLyRapChieuPhim/StarlightViewCinemaPRJ301`
