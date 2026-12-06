-- ================================================================
-- DATABASE: Starlight View Cinema (SVC)
-- Course: PRJ301 - Java Web Application
-- Database Engine: Microsoft SQL Server
-- ================================================================
USE master;
GO

IF NOT EXISTS (SELECT 1 FROM sys.databases WHERE name = 'StarlightViewCinemaDB')
BEGIN
    CREATE DATABASE StarlightViewCinemaDB COLLATE Vietnamese_CI_AS;
END
GO

USE StarlightViewCinemaDB;
GO

IF OBJECT_ID('Tickets', 'U') IS NOT NULL DROP TABLE Tickets;
IF OBJECT_ID('Bookings', 'U') IS NOT NULL DROP TABLE Bookings;
IF OBJECT_ID('Showtimes', 'U') IS NOT NULL DROP TABLE Showtimes;
IF OBJECT_ID('Seats', 'U') IS NOT NULL DROP TABLE Seats;
IF OBJECT_ID('Rooms', 'U') IS NOT NULL DROP TABLE Rooms;
IF OBJECT_ID('MovieCast', 'U') IS NOT NULL DROP TABLE MovieCast;
IF OBJECT_ID('MovieGallery', 'U') IS NOT NULL DROP TABLE MovieGallery;
IF OBJECT_ID('MovieTranslations', 'U') IS NOT NULL DROP TABLE MovieTranslations;
IF OBJECT_ID('Movies', 'U') IS NOT NULL DROP TABLE Movies;
IF OBJECT_ID('Languages', 'U') IS NOT NULL DROP TABLE Languages;
IF OBJECT_ID('SystemSettings', 'U') IS NOT NULL DROP TABLE SystemSettings;
IF OBJECT_ID('Users', 'U') IS NOT NULL DROP TABLE Users;
GO

CREATE TABLE Users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name NVARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    role VARCHAR(20) NOT NULL DEFAULT 'CUSTOMER',
    status BIT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE SystemSettings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value NVARCHAR(MAX),
    updated_at DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Languages (
    lang_code VARCHAR(10) PRIMARY KEY,
    country_name NVARCHAR(100) NOT NULL,
    flag_url VARCHAR(255) NOT NULL,
    is_active BIT NOT NULL DEFAULT 1,
    is_default BIT NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Movies (
    movie_id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(200) NOT NULL,
    english_title NVARCHAR(200),
    genre NVARCHAR(100) NOT NULL,
    duration INT NOT NULL,
    release_date DATE NOT NULL,
    end_date DATE,
    director NVARCHAR(100),
    cast NVARCHAR(500),
    description NVARCHAR(MAX),
    poster_url VARCHAR(500),
    backdrop_url VARCHAR(500),
    trailer_url VARCHAR(500),
    age_rating VARCHAR(10) NOT NULL DEFAULT 'P',
    formats VARCHAR(100) NOT NULL DEFAULT '2D',
    status VARCHAR(20) NOT NULL DEFAULT 'COMING_SOON',
    language NVARCHAR(100) NOT NULL DEFAULT N'Tiếng Việt - Phụ đề Tiếng Anh',
    country NVARCHAR(100) NOT NULL DEFAULT N'Việt Nam'
);

CREATE TABLE MovieTranslations (
    translation_id INT IDENTITY(1,1) PRIMARY KEY,
    movie_id INT NOT NULL FOREIGN KEY REFERENCES Movies(movie_id) ON DELETE CASCADE,
    lang_code VARCHAR(10) NOT NULL,
    title NVARCHAR(200) NOT NULL,
    genre NVARCHAR(100),
    description NVARCHAR(MAX),
    director NVARCHAR(100),
    cast NVARCHAR(500),
    created_at DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT UQ_SVC_Movie_Lang UNIQUE (movie_id, lang_code)
);

CREATE TABLE MovieGallery (
    gallery_id INT IDENTITY(1,1) PRIMARY KEY,
    movie_id INT NOT NULL FOREIGN KEY REFERENCES Movies(movie_id) ON DELETE CASCADE,
    image_url VARCHAR(500) NOT NULL,
    caption NVARCHAR(200)
);

CREATE TABLE MovieCast (
    cast_id INT IDENTITY(1,1) PRIMARY KEY,
    movie_id INT NOT NULL FOREIGN KEY REFERENCES Movies(movie_id) ON DELETE CASCADE,
    actor_name NVARCHAR(100) NOT NULL,
    role_name NVARCHAR(100),
    avatar_url VARCHAR(500)
);

CREATE TABLE Rooms (
    room_id INT IDENTITY(1,1) PRIMARY KEY,
    room_name NVARCHAR(100) NOT NULL,
    room_type VARCHAR(20) NOT NULL DEFAULT '2D',
    total_rows INT NOT NULL,
    total_cols INT NOT NULL,
    status BIT NOT NULL DEFAULT 1
);

CREATE TABLE Seats (
    seat_id INT IDENTITY(1,1) PRIMARY KEY,
    room_id INT NOT NULL FOREIGN KEY REFERENCES Rooms(room_id) ON DELETE CASCADE,
    seat_row CHAR(2) NOT NULL,
    seat_number INT NOT NULL,
    seat_type VARCHAR(20) NOT NULL DEFAULT 'STANDARD',
    price_modifier DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT UQ_SVC_Room_Seat UNIQUE (room_id, seat_row, seat_number)
);

CREATE TABLE Showtimes (
    showtime_id INT IDENTITY(1,1) PRIMARY KEY,
    movie_id INT NOT NULL FOREIGN KEY REFERENCES Movies(movie_id) ON DELETE CASCADE,
    room_id INT NOT NULL FOREIGN KEY REFERENCES Rooms(room_id) ON DELETE CASCADE,
    show_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    base_price DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN'
);

CREATE TABLE Bookings (
    booking_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL FOREIGN KEY REFERENCES Users(user_id) ON DELETE CASCADE,
    showtime_id INT NOT NULL FOREIGN KEY REFERENCES Showtimes(showtime_id),
    booking_code VARCHAR(20) UNIQUE NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    payment_method VARCHAR(20),
    booking_time DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Tickets (
    ticket_id INT IDENTITY(1,1) PRIMARY KEY,
    booking_id INT NOT NULL FOREIGN KEY REFERENCES Bookings(booking_id) ON DELETE CASCADE,
    seat_id INT NOT NULL FOREIGN KEY REFERENCES Seats(seat_id),
    price DECIMAL(10,2) NOT NULL
);
GO

-- ================================================================
-- SEED DATA: 5 Sample Users (Admin, Staff, 3 Customers)
-- ================================================================
SET IDENTITY_INSERT Users ON;
INSERT INTO Users (user_id, username, password, full_name, email, phone, role, status) VALUES
(1, 'admin',    '123456', N'Quản Trị Viên SVC',   'admin@svc.vn',    '0901000111', 'ADMIN',    1),
(2, 'staff',    '123456', N'Nhân Viên Rạp SVC',   'staff@svc.vn',    '0902000222', 'STAFF',    1),
(3, 'customer', '123456', N'Nguyễn Minh Khôi',    'customer@svc.vn', '0903000333', 'CUSTOMER', 1),
(4, 'thaoanh',  '123456', N'Lê Thảo Anh',         'thaoanh@svc.vn',  '0904000444', 'CUSTOMER', 1),
(5, 'quanghuy', '123456', N'Trần Quang Huy',      'quanghuy@svc.vn', '0905000555', 'CUSTOMER', 1);
SET IDENTITY_INSERT Users OFF;
GO

-- ================================================================
-- SEED DATA: Languages & SystemSettings
-- ================================================================
INSERT INTO Languages (lang_code, country_name, flag_url, is_active, is_default) VALUES
('vi', N'Việt Nam',      '/assets/images/flags/vn.svg', 1, 1),
('en', N'United States', '/assets/images/flags/us.svg', 1, 0);

INSERT INTO SystemSettings (setting_key, setting_value) VALUES
('site_title', N'Starlight View Cinema (SVC) - Trải Nghiệm Điện Ảnh Đỉnh Cao');
GO

-- ================================================================
-- SEED DATA: 10 Movies (5 NOW_SHOWING, 5 COMING_SOON)
-- ================================================================
SET IDENTITY_INSERT Movies ON;
INSERT INTO Movies (movie_id, title, english_title, genre, duration, release_date, end_date, director, cast, description, poster_url, backdrop_url, trailer_url, age_rating, formats, status, language, country) VALUES
(1, N'Vũ Trụ Vô Tận: Điểm Kỳ Dị', N'Infinite Horizon: Singularity', N'Khoa Học Viễn Tưởng, Phiêu Lưu', 142, '2026-10-18', '2027-01-15', N'Nguyễn Quang Dũng', N'Trần Bảo Sơn, Minh Hằng, Liên Bỉnh Phát',
 N'Đoàn thám hiểm không gian SVC-09 vượt qua lỗ sâu nhân tạo để tìm hành tinh mới, nhưng lại đối mặt với bí ẩn thời gian làm đảo lộn thực tại.',
 N'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=zSWdZVtXT7E', 'T13', 'IMAX, 4DX, 2D', 'NOW_SHOWING', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(2, N'Mật Danh Bóng Đêm', N'Codename: Nightfall', N'Hành Động, Giật Gân', 124, '2026-10-25', '2027-01-20', N'Lê Văn Kiệt', N'Ngô Thanh Vân, Johnny Trí Nguyễn, Kiều Minh Tuấn',
 N'Một cựu đặc vụ buộc phải tái xuất giữa lòng Sài Gòn về đêm khi mạng lưới dữ liệu an ninh quốc gia bị đánh cắp trong tích tắc.',
 N'https://images.unsplash.com/photo-1519608487953-e999c86e7455?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=TcMBFSGVi1c', 'T16', '4DX, 2D', 'NOW_SHOWING', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(3, N'Mùa Thu Không Quên', N'Unforgettable Autumn', N'Tâm Lý, Tình Cảm', 118, '2026-11-02', '2027-01-25', N'Phan Gia Nhật Linh', N'Kaity Nguyễn, Anh Tú Atus, Hồng Ánh',
 N'Hai nghệ sĩ trẻ tình cờ gặp lại nhau tại Hà Nội vào những ngày cuối thu, cùng mở lại những lá thư viết tay bị thất lạc suốt mười năm.',
 N'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1509198397868-475647b2a1e5?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=0pdqf4P9MB8', 'T13', '2D', 'NOW_SHOWING', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(4, N'Vương Quốc Mây Trắng', N'Kingdom of White Clouds', N'Hoạt Hình, Gia Đình', 102, '2026-11-08', '2027-01-30', N'Takahashi Kenji', N'Lâm Vỹ Dạ, Jun Phạm, Bé Bảo Ngọc',
 N'Cô bé Mây cùng chú rồng nhỏ băng qua bảy tầng mây để tìm lại ngọn gió mùa xuân bị đánh cắp khỏi thung lũng cổ tích.',
 N'https://images.unsplash.com/photo-1534447677768-be436bb09401?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=ByXuk9QqQkk', 'P', '3D, 2D', 'NOW_SHOWING', N'Tiếng Việt - Lồng tiếng', N'Nhật Bản - Việt Nam'),

(5, N'Ngôi Nhà Bên Rừng Sương', N'House by the Misty Woods', N'Kinh Dị, Bí Ẩn', 115, '2026-11-12', '2027-01-28', N'Trần Hữu Tấn', N'Quang Tuấn, Rima Thanh Vy, Hoàng Phúc',
 N'Chuyến nghỉ dưỡng tại căn biệt thự gỗ giữa rừng thông Đà Lạt biến thành cơn ác mộng khi từng thành viên nghe thấy tiếng gõ cửa lúc nửa đêm.',
 N'https://images.unsplash.com/photo-1509248961158-e54f6934749c?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=V6wWKNij_1M', 'T18', '4DX, 2D', 'NOW_SHOWING', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(6, N'Huyền Thoại Rồng Băng', N'Legend of the Frost Dragon', N'Giả Tưởng, Hành Động', 132, '2026-12-25', '2027-02-28', N'Victor Vũ', N'Quốc Huy, Đinh Ngọc Diệp, Thuận Nguyễn',
 N'Khi mùa đông vĩnh cửu bao trùm phương Bắc, một hiệp sĩ trẻ phải đánh thức rồng băng cổ đại để bảo vệ vương thành khỏi bóng tối.',
 N'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=EXeTwQWrcwY', 'T13', 'IMAX, 3D, 2D', 'COMING_SOON', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(7, N'Bản Giao Hưởng Đêm Giáng Sinh', N'Christmas Eve Symphony', N'Âm Nhạc, Gia Đình', 110, '2026-12-22', '2027-02-15', N'Charlie Nguyễn', N'Isaac, Phương Mỹ Chi, Nghệ sĩ Thành Lộc',
 N'Dàn nhạc giao hưởng nhí chạy đua với thời gian để kịp hoàn thành buổi hòa nhạc thiện nguyện đúng khoảnh khắc chuông Giáng Sinh ngân vang.',
 N'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=u2NuUVbfzmA', 'P', '2D', 'COMING_SOON', N'Tiếng Việt - Lồng tiếng', N'Việt Nam'),

(8, N'Chiến Binh Thép: Khởi Nguyên', N'Iron Vanguard: Genesis', N'Hành Động, Khoa Học Viễn Tưởng', 148, '2026-12-25', '2027-03-01', N'Marcus Vance', N'Chris Evans, Gemma Chan, Trương Thế Vinh',
 N'Thế hệ chiến binh cơ khí đầu tiên được kích hoạt nhằm ngăn chặn trí tuệ nhân tạo nổi loạn trên trạm quỹ đạo.',
 N'https://images.unsplash.com/photo-1535016120720-40c646be5580?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1536440136628-849c177e76a1?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=Way9Dexny3w', 'T16', 'IMAX, 4DX, 2D', 'COMING_SOON', N'Tiếng Anh - Phụ đề Tiếng Việt', N'Hoa Kỳ'),

(9, N'Chuyến Tàu Xuyên Đêm', N'Midnight Express 2099', N'Bí Ẩn, Giật Gân', 126, '2026-12-28', '2027-03-05', N'Hàm Trần', N'Thái Hòa, Phương Anh Đào, Quốc Trường',
 N'Trên chuyến tàu siêu tốc xuyên lục địa không điểm dừng, mười hai hành khách phát hiện mỗi người đều nắm giữ một mảnh ghép của vụ án mất tích.',
 N'https://images.unsplash.com/photo-1474487548417-781cb71495f3?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1509198397868-475647b2a1e5?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=YoHD9XEInc0', 'T16', '4DX, 2D', 'COMING_SOON', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(10, N'Pháo Hoa Đêm Giao Thừa', N'New Year Fireworks', N'Hài Hước, Tình Cảm', 116, '2026-12-31', '2027-03-10', N'Vũ Ngọc Đãng', N'Trấn Thành, Ninh Dương Lan Ngọc, Tuấn Trần',
 N'Ba gia đình xa lạ bị kẹt cùng nhau tại sân thượng khách sạn ven sông đúng đêm giao thừa, tạo nên chuỗi tình huống dở khóc dở cười đầy ấm áp.',
 N'https://images.unsplash.com/photo-1467810563316-b5476525c0f9?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=2LqzF5WauAw', 'K', '2D', 'COMING_SOON', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam');

SET IDENTITY_INSERT Movies OFF;
GO

-- ================================================================
-- SEED DATA: MovieTranslations (English)
-- ================================================================
INSERT INTO MovieTranslations (movie_id, lang_code, title, genre, description, director, cast) VALUES
(1,  'en', N'Infinite Horizon: Singularity', N'Sci-Fi, Adventure',       N'Crew SVC-09 crosses an artificial wormhole to search for a new habitable world, only to uncover a temporal anomaly that bends reality.', N'Nguyen Quang Dung', N'Tran Bao Son, Minh Hang, Lien Binh Phat'),
(2,  'en', N'Codename: Nightfall',           N'Action, Thriller',        N'A former operative returns to the neon streets of Saigon after the national security data grid is breached in seconds.', N'Le Van Kiet', N'Ngo Thanh Van, Johnny Tri Nguyen, Kieu Minh Tuan'),
(3,  'en', N'Unforgettable Autumn',          N'Drama, Romance',          N'Two young artists reunite by chance in Hanoi during late autumn, opening handwritten letters lost for ten years.', N'Phan Gia Nhat Linh', N'Kaity Nguyen, Anh Tu Atus, Hong Anh'),
(4,  'en', N'Kingdom of White Clouds',       N'Animation, Family',       N'Young May and her little sky dragon journey across seven cloud realms to recover the stolen spring wind.', N'Takahashi Kenji', N'Lam Vy Da, Jun Pham, Bao Ngoc'),
(5,  'en', N'House by the Misty Woods',      N'Horror, Mystery',         N'A quiet retreat at a timber villa in Da Lat turns into a waking nightmare when midnight knocks echo through the fog.', N'Tran Huu Tan', N'Quang Tuan, Rima Thanh Vy, Hoang Phuc'),
(6,  'en', N'Legend of the Frost Dragon',    N'Fantasy, Action',         N'As eternal winter closes in on the northern citadel, a young knight must awaken the ancient frost dragon.', N'Victor Vu', N'Quoc Huy, Dinh Ngoc Diep, Thuan Nguyen'),
(7,  'en', N'Christmas Eve Symphony',        N'Music, Family',           N'A youth orchestra races against the clock to stage their charity concert before the Christmas bells chime.', N'Charlie Nguyen', N'Isaac, Phuong My Chi, Thanh Loc'),
(8,  'en', N'Iron Vanguard: Genesis',       N'Action, Sci-Fi',          N'The first generation of armored vanguard units activates to stop a rogue AI aboard an orbital station.', N'Marcus Vance', N'Chris Evans, Gemma Chan, Truong The Vinh'),
(9,  'en', N'Midnight Express 2099',         N'Mystery, Thriller',       N'Aboard a non-stop transcontinental bullet train, twelve passengers realize each holds a clue to a vanished scientist.', N'Ham Tran', N'Thai Hoa, Phuong Anh Dao, Quoc Truong'),
(10, 'en', N'New Year Fireworks',            N'Comedy, Romance',         N'Three strangers and their families get snowed in on a riverside rooftop on New Year Eve, sparking hilarious warmth.', N'Vu Ngoc Dang', N'Tran Thanh, Ninh Duong Lan Ngoc, Tuan Tran');
GO

-- ================================================================
-- SEED DATA: MovieGallery (30 photos) & MovieCast (40 actors)
-- ================================================================
INSERT INTO MovieGallery (movie_id, image_url, caption) VALUES
(1, 'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?auto=format&fit=crop&w=1400&q=85', N'Cảnh tàu SVC-09 tiếp cận vành đai điểm kỳ dị'),
(1, 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=1400&q=85', N'Trạm quan sát quỹ đạo Trái Đất'),
(1, 'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?auto=format&fit=crop&w=1400&q=85', N'Hậu trường quay cảnh không trọng lực'),
(2, 'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=85', N'Đêm truy đuổi tại khu trung tâm'),
(2, 'https://images.unsplash.com/photo-1519608487953-e999c86e7455?auto=format&fit=crop&w=1400&q=85', N'Phân cảnh hành động dưới mưa neon'),
(2, 'https://images.unsplash.com/photo-1536440136628-849c177e76a1?auto=format&fit=crop&w=1400&q=85', N'Hậu trường chỉ đạo võ thuật'),
(3, 'https://images.unsplash.com/photo-1509198397868-475647b2a1e5?auto=format&fit=crop&w=1400&q=85', N'Phố cổ Hà Nội những ngày cuối thu'),
(3, 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=1400&q=85', N'Khoảnh khắc đọc lại những lá thư cũ'),
(3, 'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=85', N'Buổi ra mắt tác phẩm đầu tay'),
(4, 'https://images.unsplash.com/photo-1534447677768-be436bb09401?auto=format&fit=crop&w=1400&q=85', N'Hành trình vượt bảy tầng mây'),
(4, 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=1400&q=85', N'Thung lũng cổ tích mùa xuân'),
(4, 'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=85', N'Phác thảo tạo hình nhân vật'),
(5, 'https://images.unsplash.com/photo-1509248961158-e54f6934749c?auto=format&fit=crop&w=1400&q=85', N'Căn biệt thự gỗ giữa rừng sương'),
(5, 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=1400&q=85', N'Cảnh quay đêm tại đồi thông Đà Lạt'),
(5, 'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=85', N'Bối cảnh hành lang bí ẩn'),
(6, 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=1400&q=85', N'Vương thành phương Bắc trong bão tuyết'),
(6, 'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=85', N'Cảnh triệu hồi rồng băng cổ đại'),
(6, 'https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=85', N'Phục trang hiệp sĩ và kỹ xảo trường quay'),
(7, 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=1400&q=85', N'Buổi tập luyện trước đêm Giáng Sinh'),
(7, 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=1400&q=85', N'Sân khấu hòa nhạc thắp sáng'),
(7, 'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?auto=format&fit=crop&w=1400&q=85', N'Không khí lễ hội rực rỡ'),
(8, 'https://images.unsplash.com/photo-1535016120720-40c646be5580?auto=format&fit=crop&w=1400&q=85', N'Kích hoạt tổ đội chiến binh cơ khí'),
(8, 'https://images.unsplash.com/photo-1536440136628-849c177e76a1?auto=format&fit=crop&w=1400&q=85', N'Trạm quỹ đạo trong cảnh đối đầu AI'),
(8, 'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?auto=format&fit=crop&w=1400&q=85', N'Hiệu ứng hình ảnh IMAX'),
(9, 'https://images.unsplash.com/photo-1474487548417-781cb71495f3?auto=format&fit=crop&w=1400&q=85', N'Chuyến tàu siêu tốc xuyên đêm'),
(9, 'https://images.unsplash.com/photo-1509198397868-475647b2a1e5?auto=format&fit=crop&w=1400&q=85', N'Toa hạng nhất và những manh mối'),
(9, 'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=85', N'Hậu trường dàn dựng toa tàu'),
(10, 'https://images.unsplash.com/photo-1467810563316-b5476525c0f9?auto=format&fit=crop&w=1400&q=85', N'Màn pháo hoa khoảnh khắc giao thừa'),
(10, 'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?auto=format&fit=crop&w=1400&q=85', N'Ba gia đình trên sân thượng khách sạn'),
(10, 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=1400&q=85', N'Cảnh quay tiệc cuối năm đầy tiếng cười');

INSERT INTO MovieCast (movie_id, actor_name, role_name, avatar_url) VALUES
(1, N'Trần Bảo Sơn',   N'Cơ trưởng Minh',    'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80'),
(1, N'Minh Hằng',      N'Tiến sĩ Thiên An',  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80'),
(1, N'Liên Bỉnh Phát', N'Kỹ sư Hoàng',       'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80'),
(1, N'Quang Sự',       N'Chỉ huy trạm',      'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80'),
(2, N'Ngô Thanh Vân',     N'Đặc vụ Linh',    'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80'),
(2, N'Johnny Trí Nguyễn', N'Phong',          'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80'),
(2, N'Kiều Minh Tuấn',    N'Thanh tra Hải',  'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80'),
(2, N'Diễm My 9X',        N'Chuyên gia IT',  'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=400&q=80'),
(3, N'Kaity Nguyễn', N'Hà My',           'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80'),
(3, N'Anh Tú Atus',  N'Nhạc sĩ Khang',   'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80'),
(3, N'Hồng Ánh',     N'Bà Lan',          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80'),
(3, N'Công Dương',   N'Biên tập viên',   'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80'),
(4, N'Lâm Vỹ Dạ',  N'Lồng tiếng Mây',   'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=400&q=80'),
(4, N'Jun Phạm',   N'Lồng tiếng Rồng',  'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80'),
(4, N'Bé Bảo Ngọc',N'Cô bé Mây',        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80'),
(4, N'Đại Nghĩa',  N'Thần Gió',         'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80'),
(5, N'Quang Tuấn',     N'Kiến trúc sư Nam', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80'),
(5, N'Rima Thanh Vy',  N'Thảo Nhi',         'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80'),
(5, N'Hoàng Phúc',     N'Ông quản gia',     'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80'),
(5, N'Lâm Thanh Mỹ',   N'Bé An',            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=400&q=80'),
(6, N'Quốc Huy',      N'Hiệp sĩ Kiên',  'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80'),
(6, N'Đinh Ngọc Diệp',N'Pháp sư Băng',  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80'),
(6, N'Thuận Nguyễn',  N'Tướng quân Bắc','https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80'),
(6, N'Hoàng Oanh',    N'Công chúa',     'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=400&q=80'),
(7, N'Isaac',             N'Nhạc trưởng Đức', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80'),
(7, N'Phương Mỹ Chi',     N'Giọng ca chính',  'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80'),
(7, N'Nghệ sĩ Thành Lộc', N'Thầy giáo cũ',    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80'),
(7, N'Hứa Vĩ Văn',        N'Nhà tài trợ',     'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80'),
(8, N'Chris Evans',     N'Chỉ huy Vance',   'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80'),
(8, N'Gemma Chan',      N'Kỹ sư Lin',       'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80'),
(8, N'Trương Thế Vinh', N'Đặc nhiệm Orion', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80'),
(8, N'Karen Gillan',    N'Tiến sĩ Nova',    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=400&q=80'),
(9, N'Thái Hòa',       N'Thám tử Sơn',    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80'),
(9, N'Phương Anh Đào', N'Hành khách số 4','https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80'),
(9, N'Quốc Trường',    N'Trưởng tàu',     'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80'),
(9, N'Uyển Ân',        N'Nhà báo trẻ',    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80'),
(10, N'Trấn Thành',         N'Ông Hùng',  'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80'),
(10, N'Ninh Dương Lan Ngọc',N'Cô Chi',    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=400&q=80'),
(10, N'Tuấn Trần',          N'Khải',      'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80'),
(10, N'Lê Giang',           N'Bà Mai',    'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80');
GO

-- ================================================================
-- SEED DATA: 4 Rooms (IMAX, 4DX, 2D, 3D) & 180 Seats
-- ================================================================
SET IDENTITY_INSERT Rooms ON;
INSERT INTO Rooms (room_id, room_name, room_type, total_rows, total_cols, status) VALUES
(1, N'Phòng SVC 01 (IMAX)', 'IMAX', 6, 10, 1),
(2, N'Phòng SVC 02 (4DX)',  '4DX',  5,  8, 1),
(3, N'Phòng SVC 03 (2D)',   '2D',   5,  8, 1),
(4, N'Phòng SVC 04 (3D)',   '3D',   5,  8, 1);
SET IDENTITY_INSERT Rooms OFF;
GO

DECLARE @roomId INT = 1;
WHILE @roomId <= 4
BEGIN
    DECLARE @maxRows INT, @maxCols INT;
    SELECT @maxRows = total_rows, @maxCols = total_cols FROM Rooms WHERE room_id = @roomId;

    DECLARE @r INT = 1;
    WHILE @r <= @maxRows
    BEGIN
        DECLARE @rowChar CHAR(1) = CHAR(64 + @r);
        DECLARE @seatType VARCHAR(20) = CASE
            WHEN @r <= 2 THEN 'STANDARD'
            WHEN @r <= 4 THEN 'VIP'
            ELSE 'COUPLE'
        END;
        DECLARE @modifier DECIMAL(10,2) = CASE
            WHEN @r <= 2 THEN 0.00
            WHEN @r <= 4 THEN 15000.00
            ELSE 30000.00
        END;

        DECLARE @c INT = 1;
        WHILE @c <= @maxCols
        BEGIN
            INSERT INTO Seats (room_id, seat_row, seat_number, seat_type, price_modifier)
            VALUES (@roomId, @rowChar, @c, @seatType, @modifier);
            SET @c = @c + 1;
        END
        SET @r = @r + 1;
    END
    SET @roomId = @roomId + 1;
END
GO
