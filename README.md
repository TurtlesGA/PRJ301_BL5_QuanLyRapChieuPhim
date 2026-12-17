# PRJ301_BL5_QuanLyRapChieuPhim — Starlight View Cinema (SVC)

<p align="left">
  <img src="https://img.shields.io/badge/Project-Starlight%20View%20Cinema%20(SVC)-f5b731?style=flat-square" alt="SVC" />
  <img src="https://img.shields.io/badge/Java-17-orange?style=flat-square&logo=openjdk" alt="Java 17" />
  <img src="https://img.shields.io/badge/Jakarta%20EE-10%20(Servlet%206.0)-red?style=flat-square&logo=apachetomcat" alt="Jakarta EE 10" />
  <img src="https://img.shields.io/badge/Server-Apache%20Tomcat%2010.1%2B-blue?style=flat-square&logo=apachetomcat" alt="Tomcat 10.1+" />
  <img src="https://img.shields.io/badge/Database-SQL%20Server%20(26%20Tables)-0078D4?style=flat-square&logo=microsoftsqlserver" alt="SQL Server" />
  <img src="https://img.shields.io/badge/i18n-JSON%20(VI%20%2F%20EN)-10b981?style=flat-square" alt="i18n" />
  <img src="https://img.shields.io/badge/Responsive-320px%20%E2%86%92%201920px-3b82f6?style=flat-square" alt="Responsive" />
  <img src="https://img.shields.io/badge/Portals-Customer%20%7C%20Staff%20%7C%20Admin-e11d48?style=flat-square" alt="3 Roles" />
</p>

Hệ thống Website Quản Lý Rạp Chiếu Phim & Đặt Vé Trực Tuyến **Starlight View Cinema (SVC)** được xây dựng trên nền tảng **Java Web (Jakarta Servlet 6.0 - JSP/JSTL - JDBC - JSON)** theo mô hình **MVC (Model - View - Controller)** kết hợp **DAO Pattern & Service Layer**, giao diện tối chuẩn điện ảnh, song ngữ **VI / EN** toàn diện, hỗ trợ **3 vai trò hoàn chỉnh (Customer, Staff Config, Administrator Config)** và tối ưu responsive từ mobile (`320px`) tới desktop (`1920px`).

---

## Tổng Quan Tính Năng Đã Hoàn Thiện

### 1. Sảnh Chính, Danh Mục Phim & Tìm Kiếm (`/StarlightViewCinemaPRJ301`, `/movies`)
- **Hero Banner Carousel (Desktop) & Coverflow Poster Hero (Mobile `<= 768px`)**: Khung viền trắng kèm thanh tiến trình tự chuyển banner (tạm dừng khi rê/giữ chuột, đặt lại bộ đếm khi rời chuột), dock poster dọc, hiệu ứng chuyển động nút, điểm đánh giá sao trung bình + tổng lượt bình luận, nhãn độ tuổi (`P`, `K`, `T13`, `T16`, `T18`) và nút **Quan tâm phim (Watchlist)**.
- **Phim Đang Chiếu & Phim Sắp Chiếu**: Bố cục **2 cột trên mobile**, tải toàn bộ danh sách phim, kèm bộ đếm ngược tự động (`Ngày : Giờ : Phút : Giây` — `countdown.js`) cho phim sắp chiếu.
- **Click Toàn Bộ Box Card Phim**: Bấm vào bất kỳ vùng nào trên `.svc-movie-card` đều điều hướng trực tiếp (ưu tiên sang **Mua Vé** nếu đang chiếu, hoặc **Xem Chi Tiết** nếu sắp chiếu). Khi chưa đăng nhập, hệ thống mở ngay modal Đăng nhập và tự chuyển tiếp tới phim vừa chọn sau khi đăng nhập (`postLoginRedirect`).
- **Tìm kiếm & Bộ lọc chính xác**: Tìm kiếm theo tên phim VI/EN, lọc theo 15 thể loại, trạng thái (`NOW_SHOWING` / `COMING_SOON`), định dạng (`2D`, `3D`, `IMAX`, `4DX`) và phân loại độ tuổi.
- **Cảnh báo xác nhận độ tuổi (`age-warning.js`)**: Hiển thị hộp thoại xác nhận SweetAlert2 đối với phim giới hạn độ tuổi (`T13`, `T16`, `T18`).

### 2. Chi Tiết Phim, Đánh Giá & Watchlist (`/movie-detail`, `/review/*`, `/api/watchlist/toggle`)
- **Thông tin đa phương tiện**: Kính lúp phóng to Poster, tab **Nội dung**, **Trailer** (nhúng YouTube 16:9), **Gallery Lightbox (Zoom 1× / 2×)** từ bảng `MovieGallery`, **Diễn viên** từ bảng `MovieCast` & `Actors`.
- **Hệ thống Đánh giá (Review CRUD)**:
  - Chấm 1–5 sao, tùy chọn **ẩn danh**, nút **Hữu ích (Like)** (`ReviewLikes`).
  - **Bộ lọc từ cấm (`ProfanityFilterService` + `BannedWords`)**: Chặn từ ngữ/ký tự nhạy cảm theo kiểu khớp, phân loại và mức độ.
  - **Điều kiện đánh giá chuẩn rạp**: Chỉ tài khoản đã có vé được nhân viên **soát vào rạp (`checked_in = 1`)** và **suất chiếu đã kết thúc** mới được viết đánh giá; chặn lách luật hủy vé.
  - **Phân quyền hiển thị vai trò**: Guest/Customer xem được đánh giá nhưng ẩn nhãn role; Staff/Admin thấy đầy đủ badge vai trò.
- **Danh sách phim quan tâm (`MovieWatchlist`)**: Lưu/gỡ nhanh qua icon trái tim ở Trang chủ, Banner, Danh sách phim, Chi tiết phim và quản lý trong tab `Phim Quan Tâm`.

### 3. Luồng Đặt Vé Xem Phim Trọn Vẹn (`/booking/*`, `/booking/seat-locks`)
`Chọn Phim` → `Đăng Nhập (nếu chưa)` → `Chọn Suất Chiếu` → `Chọn Ghế` → `Chọn Bắp Nước (Combo)` → `Thanh Toán & Chọn PTTT` → `Quét Mã QR (10:00)` → `Kết Quả & Tải Vé PDF`
- **Kiểm tra phòng & suất mở bán**: Chặn đặt nếu phòng chiếu ngừng hoạt động hoặc suất chiếu bị Admin tạm ngưng mở bán (`SUSPENDED`).
- **Quy tắc ghế rạp chuẩn VN**: Tối đa 10 ghế/giao dịch, chọn liền kề trên hàng và kiểm tra không để trống 1 ghế lẻ ngoài cùng hoặc giữa hai ghế đã đặt.
- **Khóa ghế tạm thời (`SeatLocks`) & Đồng hồ đếm ngược 10:00**: Giữ ghế tạm thời trong CSDL theo phiên, ngăn 2 người đặt trùng cùng 1 ghế; background job `BookingCleanupListener` tự động hủy đơn `PENDING` quá hạn và giải phóng ghế.
- **Cấu hình Giá Vé Động (`PricingRules` + `PricingService`)**: Tự động tính phụ thu/giảm giá theo khung giờ (`TIME_SLOT`), ngày thường/cuối tuần/lễ (`DAY_TYPE`), đối tượng U22/HSSV (`AUDIENCE`) theo số tiền cố định (`FIXED`) hoặc phần trăm (`PERCENT`), đảm bảo **giá sàn tối thiểu 45.000đ/vé**.
- **Vé Điện Tử PDF (`/booking/ticket-pdf`)**: Xuất vé PDF có mã QR, song ngữ VI/EN và responsive mobile.

### 4. Luồng Đặt Bắp Nước (Combo) Độc Lập (`/combos/*`)
- Cho phép đặt riêng bắp nước không cần mua vé (tối đa 8 phần mỗi combo/đơn): `Chọn Combo` → `Xác nhận & PTTT` → `Quét Mã QR` → `Mã nhận tại quầy (#CMB...)` → **Phiếu nhận Bắp Nước PDF có mã QR (`/combos/pdf`)**.
- Quản lý đơn bắp nước `PENDING` / `PAID` / `CANCELLED` trực tiếp trong tab **Vé Của Tôi** và **Lịch Sử Giao Dịch**.

### 5. Hệ Thống Rạp & Bản Đồ Tương Tác (`/theaters`)
- Tải động từ bảng `Cinemas` theo 3 thành phố (**Hà Nội**, **Hồ Chí Minh**, **Hải Phòng**) với 8 chi nhánh và 10 phòng chiếu (`2D`, `3D`, `IMAX`, `4DX`).
- **Slider ảnh nội thất & Bản đồ Google Maps nhúng**: Cho phép kéo/phóng to bản đồ mượt mà, kèm nút mở Google Maps chỉ đường và hộp thoại Liên hệ SVC.

### 6. Xác Thực, Bảo Mật & Cổng Thành Viên (`/auth/*`, `/account`)
- **Xác thực AJAX (`/auth/login`, `/auth/register`, `/auth/forgot-password`, `/auth/logout`, `/auth/account-locked`)**:
  - Chống trùng tuyệt đối **Username**, **Email** và **Số điện thoại** (kèm Filtered Unique Index `UX_Users_Phone` trong SQL Server).
  - **Chống Brute-Force & Session Fixation**: Nhập sai mật khẩu 5 lần tự khóa đăng nhập 60 giây (đồng hồ đếm ngược động, khóa nút Đăng ký & Quên mật khẩu) và gọi `request.changeSessionId()` khi đăng nhập thành công.
  - **Tài khoản bị khóa (`status = 0`)**: Chặn đăng nhập và chuyển hướng thẳng tới trang thông báo lỗi `403`.
  - **Chống bấm đúp toàn hệ thống (`double-submit-guard.js`)**: Ngăn double-submit trên mọi form `POST` và form AJAX.
- **Trang Tài Khoản (`/account`)**: 4 tab (`Thông Tin Tài Khoản`, `Vé Của Tôi` phân trang 6 vé/trang + tiếp tục thanh toán đơn `PENDING` + hủy vé `PAID`, `Phim Quan Tâm`, `Lịch Sử Giao Dịch` tách lọc Vé / F&B phân trang 10 dòng/trang), tối ưu giao diện thẻ trên điện thoại.

### 7. Trang Thông Tin Doanh Nghiệp, Giao Diện Lễ Hội & Trang Lỗi Tùy Chỉnh
- **Trang thông tin (`/info?page=...`, `/rules`)**: Giới thiệu (lưới ảnh 3×3 + Lightbox Zoom/Pan 1×–4×), Tuyển dụng, Quy định ứng viên, Điều khoản chung, Điều khoản giao dịch, Chính sách thanh toán, Chính sách bảo mật, Quy định tại rạp, Đối tác, FAQ (nội dung lưu động trong `InfoPages` & `FaqItems`, chỉnh sửa được từ Admin).
- **Chủ đề Lễ hội & Hiệu ứng (`SiteThemeFilter` + `seasonal-effects.js`)**: Hỗ trợ nền tùy chỉnh theo dịp (Giáng sinh, Valentine...) và công tắc **Bật/Tắt hiệu ứng** (tuyết rơi, trái tim rơi) trong menu tài khoản cho cả 3 vai trò.
- **Trang báo lỗi tùy chỉnh (`web.xml`)**: Đồng bộ giao diện tối SVC + logo + nút `<- Quay Lại Trang Chủ` cho các mã `400`, `401`, `403`, `404`, `405`, `500`, `503`.

### 8. Phân Hệ Nhân Viên — Staff Config (`/staff/*`)
- **Soát Vé Tại Rạp (`/staff/checkin`)**: Tra cứu mã `#SVC` / `#POS` / `#CMB` hoặc quét ảnh QR vé; xác nhận vào rạp (`checked_in = 1`) và xác nhận giao combo bắp nước (kèm vé hoặc đơn riêng `ComboOrders`); lọc danh sách vé & bắp nước theo ngày.
- **Bán Vé Tại Quầy POS (`/staff/pos`)**: Lọc suất chưa qua giờ chiếu của ngày chọn; chọn ghế trực quan, chọn đối tượng áp giá vé động (sàn `45.000đ`), bán kèm combo bắp nước, chọn hình thức thu tiền (**Tiền mặt / QR chuyển khoản / Thẻ**); thống kê đơn vừa bán trong ca, in lại hóa đơn (`/staff/receipt`) và hủy đơn tại quầy.
- **Bán Bắp Nước / Combo Riêng (`/staff/combos`)**: Lưới 3 cột bán nhanh combo tại quầy (tối đa 8 phần/món), thống kê doanh thu theo phương thức thu tiền trong ca.

### 9. Phân Hệ Quản Trị — Administrator Config (`/admin/*`)
- **Bảo mật URL Sạch (`AdminCleanUrlFilter`)**: Toàn bộ lọc, sắp xếp và phân trang đều đi qua POST điều hướng ẩn query trên thanh địa chỉ; bấm **F5 (Refresh)** trên các trang danh sách sẽ tự động xóa bộ lọc về mặc định.
- **Quản Trị Chung**:
  - **Tổng Quan (`/admin/dashboard`)**: 4 thẻ KPI (Tổng doanh thu, Vé đã bán, Tổng số phim, Tổng người dùng) và bảng 15 đơn gần đây nhất (ưu tiên đơn thực tế mới nhất).
  - **Người Dùng (`/admin/users`, `/admin/user-edit`)**: Sắp xếp tự nhiên từng cột, phân trang / xem tất cả, CRUD, khóa/mở khóa và xóa với xác nhận SweetAlert2.
  - **Lịch Sử Đặt Vé / Combo (`/admin/bookings`)**: Cột **ID** + Mã đơn, lọc `Tất cả` / `Vé Xem Phim / Combo` / `Combo Riêng`, sắp xếp mọi cột, hủy đơn hoàn ghế và dọn dẹp lịch sử Admin.
  - **Cài Đặt Hệ Thống (`/admin/settings`)**: Đổi tên thương hiệu, favicon, chủ đề lễ hội & hiệu ứng, chỉnh sửa nội dung song ngữ `InfoPages` & `FaqItems` kèm nút Reset về mặc định.
- **Rạp Chiếu**:
  - **Quản Lý Cụm Rạp (`/admin/cinemas`)**: CRUD 8 chi nhánh rạp (tên, thành phố, địa chỉ VI/EN, tọa độ Google Maps, danh sách ảnh nội thất, bật/tắt).
  - **Quản Lý Phòng Chiếu (`/admin/rooms`) & Sơ Đồ Ghế (`/admin/room-seats`)**: CRUD & đóng/mở phòng chiếu; trình chỉnh sửa sơ đồ ghế hỗ trợ **kéo chuột chọn nhiều ghế** để đổi loại (`Thường` / `VIP` / `Đôi`) hoặc khóa/ẩn ghế hỏng.
- **Phim**:
  - **Quản Lý Phim (`/admin/movies`, `/admin/movie-form`)**: CRUD phim song ngữ, kiểm tra chặt thời lượng (`1–1440` phút), link YouTube trailer hợp lệ, CRUD diễn viên (`/admin/actors`) có xem trước, thêm bộ sưu tập ảnh từ link hoặc kéo-thả upload (`/admin/upload-image`).
  - **Quản Lý Suất Chiếu (`/admin/showtimes`)**: Chọn lịch nhanh & giờ/phút, tự động **chặn trùng khung giờ** trên cùng phòng, sắp xếp theo cột (gồm `ID`), tạm ngưng/mở bán lại và dọn suất quá hạn.
- **Dịch Vụ**:
  - **Combo Bắp Nước (`/admin/combos`)**: CRUD combo song ngữ, badge khuyến mãi và bật/tắt trạng thái bán.
  - **Giá Vé Động (`/admin/pricing`)**: Thêm/sửa/bật-tắt quy tắc `TIME_SLOT`, `DAY_TYPE`, `AUDIENCE` với kiểu điều chỉnh `FIXED` (VNĐ) hoặc `PERCENT` (thanh kéo %).
  - **Đánh Giá và Từ Cấm (`/admin/reviews`)**: Kiểm duyệt/xóa bình luận vi phạm và CRUD danh sách `BannedWords` (kiểu khớp, phân loại, mức độ VI/EN).

### Lộ trình phát triển tiếp theo (Planned)
- Tích điểm thành viên (**Loyalty Points**) và mã giảm giá (**Vouchers**).

---

## Công Nghệ Sử Dụng

- **Backend**: Java 17, Jakarta EE 10 / Servlet 6.0, JSP & JSTL 2.0, JDBC, Apache Tomcat 10.1+
- **Kiến trúc**: MVC + DAO Pattern + Service Layer + Filters (`AdminAuthFilter`, `StaffAuthFilter`, `AdminCleanUrlFilter`, `SiteThemeFilter`, `EncodingFilter`) + Background Listener (`BookingCleanupListener`)
- **Database**: Microsoft SQL Server (`StarlightViewCinemaDB`, `COLLATE Vietnamese_CI_AS`) — **26 bảng**
- **Frontend**: HTML5, Custom Dark Cinema CSS (`svc-theme.css`, `admin.css`), Vanilla JS (ES6+), Tabler Icons, SweetAlert2, Flatpickr, `html2pdf.js`, Leaflet + OpenStreetMap

---

## Cấu Trúc Dự Án Chính

```text
PRJ301_BL5_QuanLyRapChieuPhim/
├── database/
│   ├── svc_cinema_db.sql              # Schema 26 bảng + seed đầy đủ (Users, Movies, Cinemas, Rooms, Seats, Showtimes, Combos, PricingRules, BannedWords, InfoPages, FaqItems...)
│   ├── createdb.sql                   # Script tách riêng tạo cấu trúc 26 bảng & index
│   └── insertData.sql                 # Script tách riêng nạp dữ liệu mẫu
├── src/java/com/svc/
│   ├── context/DBContext.java         # Kết nối SQL Server (StarlightViewCinemaDB)
│   ├── filter/                        # EncodingFilter, SiteThemeFilter, AdminAuthFilter, StaffAuthFilter, AdminCleanUrlFilter
│   ├── listener/BookingCleanupListener.java # Job nền tự động hủy đơn quá hạn
│   ├── service/                       # PricingService, ProfanityFilterService, SiteSettingsService
│   ├── util/                          # JsonUtil, RequestParamUtil, SqlOrderUtil...
│   ├── model/                         # 15 Models (User, Movie, Room, Seat, Showtime, Booking, Combo, ComboOrder, MovieReview, PricingRule...)
│   ├── dao/                           # 30 DAOs (Customer, Staff POS/Checkin, Admin CRUD/Dashboard/Settings...)
│   └── controller/                    # 33 Controllers (Public/Booking/Account/Auth + Staff* + Admin*)
└── web/
    ├── assets/
    │   ├── css/                       # svc-theme.css, admin.css
    │   ├── i18n/{vi.json, en.json}
    │   ├── images/                    # svc-logo.jpg, payment/
    │   ├── uploads/                   # Ảnh gallery phim tải lên từ Admin
    │   └── js/                        # i18n, auth-modal, account, booking, countdown, age-warning, double-submit-guard, seasonal-effects, admin, ...
    └── WEB-INF/
        ├── web.xml                    # Servlet 6.0, Filters, custom error-page (400/401/403/404/405/500/503)
        └── views/
            ├── common/                # header.jsp, auth-modal.jsp, footer.jsp
            ├── booking/               # showtimes, seat-selection, combo-selection, checkout, payment-qr, booking-result, ticket-pdf, standalone-combos, ...
            ├── staff/                 # checkin.jsp, pos.jsp, combos.jsp, receipt.jsp
            ├── admin/                 # dashboard, users, bookings, settings, cinemas, rooms, room-seats, movies, movie-form, showtimes, combos, pricing, reviews, common/
            ├── error/                 # 401.jsp, 405.jsp, 503.jsp, error-view.jsp
            ├── info/                  # Các trang thông tin doanh nghiệp song ngữ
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

Hỗ trợ chọn nhanh qua hộp **Tài khoản Demo (1-Click)** trong modal Đăng nhập (cùng 16 tài khoản bổ sung trong `svc_cinema_db.sql`):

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
