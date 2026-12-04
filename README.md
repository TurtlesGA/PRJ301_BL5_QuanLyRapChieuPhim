# PRJ301_BL5_QuanLyRapChieuPhim — Starlight View Cinema (SVC)

<p align="left">
  <img src="https://img.shields.io/badge/Project-Starlight%20View%20Cinema%20(SVC)-f5b731?style=flat-square" alt="SVC" />
  <img src="https://img.shields.io/badge/Java-17-orange?style=flat-square&logo=openjdk" alt="Java 17" />
  <img src="https://img.shields.io/badge/Jakarta%20EE-10%20(Servlet%206.0)-red?style=flat-square&logo=apachetomcat" alt="Jakarta EE 10" />
  <img src="https://img.shields.io/badge/Server-Apache%20Tomcat%2010.1%2B-blue?style=flat-square&logo=apachetomcat" alt="Tomcat 10.1+" />
  <img src="https://img.shields.io/badge/Database-SQL%20Server-0078D4?style=flat-square&logo=microsoftsqlserver" alt="SQL Server" />
  <img src="https://img.shields.io/badge/i18n-JSON%20(VI%20%2F%20EN)-10b981?style=flat-square" alt="i18n" />
  <img src="https://img.shields.io/badge/UI-Dark%20Cinema%20Theme-0b0d13?style=flat-square" alt="Dark Cinema UI" />
</p>

Hệ thống Website Rạp Chiếu Phim **Starlight View Cinema (SVC)** được xây dựng mới hoàn toàn trên nền tảng **Java Web (Jakarta Servlet 6.0 - JSP - JDBC - JSON)** theo mô hình **MVC (Model - View - Controller)** kết hợp **DAO Pattern**, hướng tới trải nghiệm giao diện tối chuẩn điện ảnh, đa ngôn ngữ động và tương tác mượt mà không cần tải lại trang.

---

## Giới Thiệu Dự Án

### Các chức năng đã hoàn thiện

- **Sảnh Chính & Danh Mục Phim (`/StarlightViewCinemaPRJ301`, `/movies`)**:
  - Tự động chuyển hướng từ trang gốc (`index.jsp`) sang `/StarlightViewCinemaPRJ301`.
  - **Hero Banner Carousel**: Trình chiếu nổi bật các phim đang chiếu với nút điều hướng Trái/Phải đổ bóng, thanh chỉ báo tiến trình và tự động chuyển slide.
  - **Phim Đang Chiếu (5 phim) & Phim Sắp Chiếu (5 phim)**: Tiêu đề trang trí đường viền đôi phong cách rạp chiếu phim, hiệu ứng rê chuột hiển thị nút **Xem Chi Tiết** (đã chống lỗi kẹt hover khi bấm Back trình duyệt qua `pageshow`).
  - **Header đồng bộ & Menu thả xuống**: Logo **SVCinema** quay về trang chủ, thanh tìm kiếm phim theo tên/thể loại/diễn viên, menu hover viền trắng nền tối (`Phim`, `Rạp SVC`, `Xem Thêm` → `SVC Rule`), nút **Mua Vé Ngay** ↔ **Buy Ticket Now** tự động đổi theo ngôn ngữ, bộ chuyển ngôn ngữ `VI / EN` và nút **Thành viên** ở góc phải.

- **Chi Tiết Phim Nâng Cao (`/movie-detail?id=...`)**:
  - **Kính lúp phóng to Poster (Hover Magnifier Lens)**: Rê chuột lên poster phim để hiển thị khung kính lúp và ô phóng to chi tiết bên cạnh.
  - **Thông tin đầy đủ**: Tên phim (VI/EN), nhãn độ tuổi (`P`, `K`, `T13`, `T16`, `T18`), định dạng (`IMAX`, `4DX`, `3D`, `2D`), đạo diễn, thể loại, ngày khởi chiếu, thời lượng, ngôn ngữ, quốc gia và nội dung phim.
  - **Nút Xem Trailer & Tab Điều Hướng**: Bấm **Xem Trailer** sẽ kích hoạt tab `Trailer` và cuộn mượt xuống video YouTube nhúng; tab **Gallery** hỗ trợ bấm phóng to toàn màn hình (Lightbox) kèm **Zoom 2×** và chuyển ảnh Trái/Phải; tab **Diễn viên** hiển thị chân dung tròn cùng vai diễn từ bảng `MovieCast`.

- **Hệ Thống Rạp SVC (`/theaters`)**:
  - Bảng chọn cụm rạp theo 3 thành phố (**Hà Nội**, **Hồ Chí Minh**, **Hải Phòng**) và danh sách chi nhánh tương ứng (ví dụ: *SVC Vincom Times City*, *SVC Vincom Landmark 81*, *SVC Vincom Imperia Hải Phòng*...).
  - Hiệu ứng thông báo **Đang Tải Thông Tin...**, khung **THEATER INFORMATION** tự động chuyển ảnh nội thất rạp kèm lớp phủ shadow hiển thị địa chỉ, Fax, Hotline.
  - Nút **XEM BẢN ĐỒ** mở trực tiếp Google Maps ngay trong trang thông tin rạp (modal `<iframe>`) và nút **LIÊN HỆ SVC**.

- **Xác Thực Động Tại Sảnh Chính (`/auth/*`)**:
  - Bấm **Thành viên** mở hộp thoại động ngay trên sảnh chính sử dụng AJAX `fetch` + phản hồi JSON (không rời trang):
    - **Đăng nhập (`/auth/login`)**: Hỗ trợ đăng nhập bằng `username` hoặc `email`, kèm khung **Tài khoản Demo (1-Click)** cho `Customer`, `Staff`, `Admin` ngay dưới mục Quên mật khẩu.
    - **Đăng ký (`/auth/register`)**: Kiểm tra hợp lệ (mật khẩu ≥ 8 ký tự, trùng username/email) và lưu trực tiếp vào bảng `Users` trong SQL Server.
    - **Quên mật khẩu 2 bước (`/auth/forgot-password`)**: Nhập email đã đăng ký → cấp mã xác thực OTP 6 số mặc định `123456` lưu trong Session → xác nhận OTP và cập nhật mật khẩu mới vào CSDL.

- **Đa Ngôn Ngữ JSON (i18n)** (`vi.json`, `en.json`, `i18n.js`):
  - Chuyển đổi tức thì giữa Tiếng Việt (`VI`) và Tiếng Anh (`EN`), lưu tùy chọn trong `localStorage` (`svc_lang`).
  - Dịch đồng bộ toàn bộ giao diện (bao gồm `Mua Vé Ngay` ↔ `Buy Ticket Now`) và dữ liệu phim (tên, thể loại, mô tả từ bảng `MovieTranslations`).

- **Footer 4 Cột & Trang Thông Tin Doanh Nghiệp (`/info?page=...`)**:
  - Footer 4 cột in đậm (`SVC Việt Nam`, `Điều khoản sử dụng`, `Kết nối với chúng tôi` gồm Facebook/Instagram/YouTube, `Chăm sóc khách hàng`) và thông tin **Công ty TNHH Starlight View Cinema Việt Nam**.
  - Trang `/info?page=...` (bao gồm cả chuyển hướng từ `/rules` → `/info?page=theater-rules`) thiết kế 2 cột sắc nét, **không bo tròn góc (`border-radius: 0`)**.

### Lộ trình phát triển tiếp theo (Planned)
- Luồng đặt vé & chọn sơ đồ ghế theo chi nhánh rạp và phòng chiếu (`IMAX`, `4DX`, `2D`, `3D`).
- Thanh toán QR Pay giả lập, giữ chỗ tạm thời và vé điện tử (E-Ticket).
- Phân hệ Quản trị (Admin Dashboard) và Nhân viên soát vé (Staff Portal).

---

## Công Nghệ Sử Dụng

- **Ngôn ngữ**: Java 17
- **Web Layer**:
  - **Jakarta EE 10 / Servlet 6.0** (`jakarta.servlet.*`)
  - **JSP (JavaServer Pages)** & **JSTL 2.0** (`http://java.sun.com/jsp/jstl/core`)
  - Web Server: **Apache Tomcat 10.1+**
- **Kiến trúc**: MVC + DAO Pattern + JSON AJAX API (`JsonUtil`)
- **Cơ sở dữ liệu**:
  - **Microsoft SQL Server** (`StarlightViewCinemaDB`, `COLLATE Vietnamese_CI_AS`)
  - Driver JDBC: `mssql-jdbc-13.2.0.jre11.jar` với cấu hình Unicode UTF-8 đầy đủ
- **Frontend**:
  - Semantic HTML5 + Custom Dark Cinema CSS (`svc-theme.css`), Font **Be Vietnam Pro** & **Oswald**, **Tabler Icons**
  - Vanilla JavaScript (ES6+) cho Hero Carousel, Poster Magnifier Zoom, Gallery Lightbox 2×, Theater Map Modal, Auth Modal AJAX và JSON i18n Engine (`i18n.js`).

---

## Cấu Trúc Thư Mục Dự Án

```text
PRJ301_BL5_QuanLyRapChieuPhim/
├── allowedlib/                                  # Thư viện JAR (tham chiếu bởi NetBeans)
│   ├── jakarta.servlet.jsp.jstl-2.0.0.jar
│   ├── jakarta.servlet.jsp.jstl-api-2.0.0.jar
│   └── mssql-jdbc-13.2.0.jre11.jar
├── database/
│   ├── svc_cinema_db.sql                        # Script khởi tạo CSDL StarlightViewCinemaDB (Users, Movies, Rooms, Seats...)
│   └── upgrade_movie_details.sql                # Script nâng cấp bảng Movies, tạo & nạp MovieGallery (30 ảnh) và MovieCast (40 diễn viên)
├── nbproject/                                   # Cấu hình dự án Apache NetBeans Ant Web
├── src/
│   ├── conf/
│   │   └── MANIFEST.MF
│   └── java/
│       └── com/svc/
│           ├── context/
│           │   └── DBContext.java               # Kết nối SQL Server (StarlightViewCinemaDB)
│           ├── filter/
│           │   └── EncodingFilter.java          # Thiết lập mã hóa UTF-8 cho mọi request/response
│           ├── util/
│           │   └── JsonUtil.java                # Escape và ghi phản hồi JSON chuẩn UTF-8
│           ├── model/
│           │   ├── User.java
│           │   ├── Movie.java                   # Hỗ trợ getTrailerEmbedUrl() chuyển đổi link YouTube
│           │   ├── MovieCastItem.java
│           │   ├── MovieGalleryItem.java
│           │   └── Room.java
│           ├── dao/
│           │   ├── UserDAO.java
│           │   ├── MovieDAO.java
│           │   └── RoomDAO.java
│           └── controller/
│               ├── HomeController.java          # /StarlightViewCinemaPRJ301, /home
│               ├── MoviesController.java        # /movies
│               ├── MovieDetailController.java   # /movie-detail
│               ├── TheaterController.java       # /theaters
│               ├── InfoController.java          # /info
│               ├── RuleController.java          # /rules -> redirect /info?page=theater-rules
│               └── auth/
│                   └── AuthController.java      # /auth/login, /auth/register, /auth/forgot-password, /auth/logout
├── web/
│   ├── index.jsp                                # Chuyển hướng mặc định -> /StarlightViewCinemaPRJ301
│   ├── META-INF/
│   │   └── context.xml                          # Context path: /PRJ301_BL5_QuanLyRapChieuPhim
│   ├── assets/
│   │   ├── css/
│   │   │   └── svc-theme.css                    # Hệ thống giao diện tối chuẩn điện ảnh & sharp-edge info layout
│   │   ├── i18n/
│   │   │   ├── vi.json                          # Từ điển tiếng Việt
│   │   │   └── en.json                          # Từ điển tiếng Anh
│   │   ├── images/
│   │   │   └── svc-logo.jpg                     # Logo & Favicon Starlight View Cinema
│   │   └── js/
│   │       ├── i18n.js                          # Bộ chuyển đổi ngôn ngữ động JSON
│   │       ├── auth-modal.js                    # Xử lý Đăng nhập / Đăng ký / Quên mật khẩu OTP & pageshow
│   │       ├── home.js                          # Hero banner slider
│   │       ├── movie-detail.js                  # Tab, Kính lúp Zoom Poster & Gallery Lightbox 2x
│   │       └── theaters.js                      # Chọn 3 thành phố/chi nhánh, auto-slider & Google Maps modal
│   └── WEB-INF/
│       ├── web.xml                              # Cấu hình Servlet 6.0, EncodingFilter, UTF-8 & MIME mapping
│       ├── lib/                                 # Thư viện JAR triển khai trong WAR
│       └── views/
│           ├── common/
│           │   ├── header.jsp                   # Logo SVCinema, Search, Hover Dropdowns, i18n, Thành viên
│           │   ├── auth-modal.jsp               # Hộp thoại Đăng nhập / Đăng ký / Quên mật khẩu OTP
│           │   └── footer.jsp                   # Footer 4 cột, Social (FB/IG/YT) & thông tin Công ty TNHH
│           ├── home.jsp                         # Sảnh chính SVC
│           ├── movies.jsp                       # Danh sách & tìm kiếm phim
│           ├── movie-detail.jsp                 # Chi tiết phim, Kính lúp Poster, Trailer, Gallery & Diễn viên
│           ├── theaters.jsp                     # Hệ thống rạp SVC & Google Maps
│           └── info.jsp                         # Các trang giới thiệu, điều khoản, chính sách & quy định rạp
├── build.xml
└── README.md
```

---

## Danh Sách Đường Dẫn Chính (Endpoints)

| Đường dẫn (URL) | Servlet | Chức năng |
|:---|:---|:---|
| `/` | `index.jsp` | Tự động `sendRedirect` sang `/StarlightViewCinemaPRJ301` |
| `/StarlightViewCinemaPRJ301`, `/home` | `HomeController` | Trang chủ SVC (Hero Carousel, Phim Đang Chiếu, Phim Sắp Chiếu) |
| `/movies` | `MoviesController` | Danh sách phim, lọc `NOW_SHOWING` / `COMING_SOON` và tìm kiếm `?q=...` |
| `/movie-detail?id={id}` | `MovieDetailController` | Chi tiết phim, Kính lúp Poster, Trailer, Gallery Zoom & Diễn viên |
| `/theaters` | `TheaterController` | Danh sách cụm rạp theo 3 thành phố, thông tin rạp & Google Maps modal |
| `/info?page={slug}` | `InfoController` | Trang thông tin doanh nghiệp, điều khoản, chính sách & quy định rạp |
| `/rules` | `RuleController` | Chuyển hướng trực tiếp sang `/info?page=theater-rules` |
| `/auth/login`, `/auth/register`, `/auth/forgot-password`, `/auth/logout` | `AuthController` | API xác thực JSON phục vụ Auth Modal động tại sảnh chính |

---

## Hướng Dẫn Cài Đặt Cơ Sở Dữ Liệu

### Bước 1: Khởi tạo CSDL trên Microsoft SQL Server

Bạn có thể chạy bằng **SSMS** hoặc **PowerShell (`sqlcmd` với `-f 65001` để giữ chuẩn UTF-8 tiếng Việt)**:

```powershell
sqlcmd -S localhost -U sa -P 123 -C -f 65001 -i "database\svc_cinema_db.sql"
sqlcmd -S localhost -U sa -P 123 -C -f 65001 -i "database\upgrade_movie_details.sql"
```

Dữ liệu mẫu khởi tạo gồm:
- **5 tài khoản** (`Users`)
- **10 phim mới hoàn toàn** (`Movies` + bản dịch tiếng Anh trong `MovieTranslations`): 5 phim `NOW_SHOWING`, 5 phim `COMING_SOON` (phim sớm nhất khởi chiếu `2026-11-25`, 4 phim còn lại từ `2026-12-22` đến `2026-12-31`)
- **4 phòng chiếu** (`IMAX`, `4DX`, `2D`, `3D`) cùng **180 ghế** tự động sinh trong `Seats`
- **30 ảnh Gallery** (`MovieGallery`) và **40 diễn viên** (`MovieCast`)

### Bước 2: Kiểm tra thông số kết nối JDBC

Mở file [src/java/com/svc/context/DBContext.java](src/java/com/svc/context/DBContext.java) và cập nhật nếu thông số SQL Server trên máy bạn khác mặc định:

```java
private static final String SERVER_NAME = "localhost";
private static final String PORT_NUMBER = "1433";
private static final String DATABASE_NAME = "StarlightViewCinemaDB";
private static final String USER_ID = "sa";
private static final String PASSWORD = "123";
```

---

## Tài Khoản Trải Nghiệm Mẫu

Có thể chọn nhanh trực tiếp qua hộp **Tài khoản Demo (1-Click)** trong cửa sổ Đăng nhập tại sảnh chính:

| Username | Email | Mật khẩu | Vai trò |
|:---|:---|:---|:---|
| `admin` | `admin@svc.vn` | `123456` | `ADMIN` |
| `staff` | `staff@svc.vn` | `123456` | `STAFF` |
| `customer` | `customer@svc.vn` | `123456` | `CUSTOMER` |
| `thaoanh` | `thaoanh@svc.vn` | `123456` | `CUSTOMER` |
| `quanghuy` | `quanghuy@svc.vn` | `123456` | `CUSTOMER` |

- **Mã OTP Quên mật khẩu mặc định**: `123456` (nhập bất kỳ email nào trong bảng trên ở màn hình Quên mật khẩu).

---

## Hướng Dẫn Chạy Dự Án

> [!IMPORTANT]
> **Yêu cầu môi trường**:
> - **JDK**: Java 17
> - **Web Server**: **Apache Tomcat 10.1+** (hỗ trợ Jakarta EE 10 / `jakarta.servlet.*`; không dùng Tomcat 9 trở xuống).

### Chạy với Apache NetBeans (Khuyến nghị)
1. Mở **Apache NetBeans** → **File** → **Open Project** → chọn thư mục `PRJ301_BL5_QuanLyRapChieuPhim`.
2. Chuột phải vào project → **Properties** → mục **Run** → chọn Server là **Apache Tomcat 10.1**.
3. Chuột phải vào project → **Clean and Build**.
4. Nhấn **Run (F6)**. Trình duyệt sẽ mở và tự động chuyển hướng tới:
   `http://localhost:8080/PRJ301_BL5_QuanLyRapChieuPhim/StarlightViewCinemaPRJ301`

### Chạy với IntelliJ IDEA Ultimate
1. Mở thư mục `PRJ301_BL5_QuanLyRapChieuPhim` bằng IntelliJ IDEA Ultimate.
2. Trong **Project Structure**, chọn **JDK 17**, thêm các file JAR trong `allowedlib/` vào **Dependencies**, và cấu hình **Web Application: Exploded** trỏ tới thư mục `web/`.
3. Tạo cấu hình **Tomcat Server (Local)** trỏ tới Tomcat 10.1+, deploy artifact với Application context `/PRJ301_BL5_QuanLyRapChieuPhim` và nhấn **Run**.
