USE StarlightViewCinemaDB;
GO

-- 1. Add language & country columns to Movies if missing
IF COL_LENGTH('Movies', 'language') IS NULL
BEGIN
    ALTER TABLE Movies ADD language NVARCHAR(100) NOT NULL DEFAULT N'Tiếng Việt - Phụ đề Tiếng Anh';
END
IF COL_LENGTH('Movies', 'country') IS NULL
BEGIN
    ALTER TABLE Movies ADD country NVARCHAR(100) NOT NULL DEFAULT N'Việt Nam';
END
GO

-- 2. Update language, country, and valid embeddable YouTube trailer URLs for all 10 movies
UPDATE Movies SET language = N'Tiếng Việt - Phụ đề Tiếng Anh', country = N'Việt Nam', trailer_url = 'https://www.youtube.com/watch?v=zSWdZVtXT7E' WHERE movie_id = 1;
UPDATE Movies SET language = N'Tiếng Việt - Phụ đề Tiếng Anh', country = N'Việt Nam', trailer_url = 'https://www.youtube.com/watch?v=TcMBFSGVi1c' WHERE movie_id = 2;
UPDATE Movies SET language = N'Tiếng Việt - Phụ đề Tiếng Anh', country = N'Việt Nam', trailer_url = 'https://www.youtube.com/watch?v=0pdqf4P9MB8' WHERE movie_id = 3;
UPDATE Movies SET language = N'Tiếng Việt - Lồng tiếng',         country = N'Nhật Bản - Việt Nam', trailer_url = 'https://www.youtube.com/watch?v=ByXuk9QqQkk' WHERE movie_id = 4;
UPDATE Movies SET language = N'Tiếng Việt - Phụ đề Tiếng Anh', country = N'Việt Nam', trailer_url = 'https://www.youtube.com/watch?v=V6wWKNij_1M' WHERE movie_id = 5;
UPDATE Movies SET language = N'Tiếng Việt - Phụ đề Tiếng Anh', country = N'Việt Nam', trailer_url = 'https://www.youtube.com/watch?v=EXeTwQWrcwY' WHERE movie_id = 6;
UPDATE Movies SET language = N'Tiếng Việt - Lồng tiếng',         country = N'Việt Nam', trailer_url = 'https://www.youtube.com/watch?v=u2NuUVbfzmA' WHERE movie_id = 7;
UPDATE Movies SET language = N'Tiếng Anh - Phụ đề Tiếng Việt', country = N'Hoa Kỳ',   trailer_url = 'https://www.youtube.com/watch?v=Way9Dexny3w' WHERE movie_id = 8;
UPDATE Movies SET language = N'Tiếng Việt - Phụ đề Tiếng Anh', country = N'Việt Nam', trailer_url = 'https://www.youtube.com/watch?v=YoHD9XEInc0' WHERE movie_id = 9;
UPDATE Movies SET language = N'Tiếng Việt - Phụ đề Tiếng Anh', country = N'Việt Nam', trailer_url = 'https://www.youtube.com/watch?v=2LqzF5WauAw' WHERE movie_id = 10;
GO

-- 3. Create MovieGallery table
IF OBJECT_ID('MovieGallery', 'U') IS NOT NULL DROP TABLE MovieGallery;
CREATE TABLE MovieGallery (
    gallery_id INT IDENTITY(1,1) PRIMARY KEY,
    movie_id   INT NOT NULL FOREIGN KEY REFERENCES Movies(movie_id) ON DELETE CASCADE,
    image_url  VARCHAR(500) NOT NULL,
    caption    NVARCHAR(200)
);
GO

-- Seed 3-4 scene/behind-the-scenes photos per movie (30 rows)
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
GO

-- 4. Create MovieCast table
IF OBJECT_ID('MovieCast', 'U') IS NOT NULL DROP TABLE MovieCast;
CREATE TABLE MovieCast (
    cast_id    INT IDENTITY(1,1) PRIMARY KEY,
    movie_id   INT NOT NULL FOREIGN KEY REFERENCES Movies(movie_id) ON DELETE CASCADE,
    actor_name NVARCHAR(100) NOT NULL,
    role_name  NVARCHAR(100),
    avatar_url VARCHAR(500)
);
GO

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
