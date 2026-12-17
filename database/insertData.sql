-- ================================================================
-- SEED DATA: Starlight View Cinema (SVC)
-- Course: PRJ301 - Java Web Application
-- Database Engine: Microsoft SQL Server
-- Prerequisite: Run createdb.sql first
-- ================================================================
USE StarlightViewCinemaDB;
GO

-- ================================================================
-- SEED DATA: Users (19 accounts: 15 Customer, 2 Staff, 2 Admin)
-- ================================================================
SET IDENTITY_INSERT Users ON;
INSERT INTO Users (user_id, username, password, full_name, email, phone, role, status) VALUES
(1,  'admin',        '123456',       N'Quản Trị Viên SVC',            'admin@svc.vn',          '0901000111', 'ADMIN',    1),
(2,  'staff',        '123456',       N'Nhân Viên Rạp SVC',            'staff@svc.vn',          '0902000222', 'STAFF',    1),
(3,  'customer',     '123456',       N'Nguyễn Minh Khôi',             'customer@svc.vn',       '0903000333', 'CUSTOMER', 1),
(4,  'thaoanh',      '123456',       N'Lê Thảo Anh',                  'thaoanh@svc.vn',        '0904000444', 'CUSTOMER', 1),
(5,  'quanghuy',     '123456',       N'Trần Quang Huy',               'quanghuy@svc.vn',       '0905000555', 'CUSTOMER', 1),
(6,  'minhtuan99',   'Tuan@2026',    N'Phạm Minh Tuấn',               'minhtuan99@gmail.com',  '0911000101', 'CUSTOMER', 1),
(7,  'lanhuong.vh',  'Huong#8899',   N'Vũ Hoàng Lan Hương',           'lanhuong.vh@yahoo.com', '0912000102', 'CUSTOMER', 1),
(8,  'ducmanh.dev',  'Manh!4521',    N'Đặng Đức Mạnh',                'ducmanh.dev@outlook.com','0913000103','CUSTOMER', 1),
(9,  'ngocmai.le',   'Mai$7741',     N'Lê Ngọc Mai',                  'ngocmai.le@icloud.com', '0914000104', 'CUSTOMER', 1),
(10, 'hoangnam.fpt', 'NamFpt#90',    N'Bùi Hoàng Nam',                'hoangnam.fpt@fpt.edu.vn','0915000105','CUSTOMER', 1),
(11, 'thuytrang.ng', 'Trang@6622',   N'Nguyễn Thùy Trang',            'thuytrang.ng@hotmail.com','0916000106','CUSTOMER',1),
(12, 'giabao.trn',   'BaoPro*31',    N'Trần Gia Bảo',                 'giabao.trn@proton.me',  '0917000107', 'CUSTOMER', 1),
(13, 'staff.hanoi',  'SvcStaffHN#1', N'Nguyễn Văn Hùng (NV Hà Nội)',  'staff.hanoi@svc.vn',    '0931000201', 'STAFF',    1),
(14, 'admin.ops',    'SvcAdminOps!9',N'Quản Trị Vận Hành SVC',        'admin.ops@svc.vn',      '0941000301', 'ADMIN',    1),
(15, 'khanhlinh.tr', 'Linh@2026',    N'Trần Khánh Linh',              'khanhlinh.tr@gmail.com','0918000108', 'CUSTOMER', 1),
(16, 'hoanglong.ng', 'Long#9922',    N'Nguyễn Hoàng Long',            'hoanglong.ng@gmail.com','0919000109', 'CUSTOMER', 1),
(17, 'phuongvy.vo',  'VyPro!8811',   N'Võ Phương Vy',                 'phuongvy.vo@gmail.com', '0920000110', 'CUSTOMER', 1),
(18, 'tuankiet.ph',  'Kiet$5544',    N'Phạm Tuấn Kiệt',               'tuankiet.ph@gmail.com', '0921000111', 'CUSTOMER', 1),
(19, 'myduyen.do',   'Duyen*3377',   N'Đỗ Mỹ Duyên',                  'myduyen.do@gmail.com',  '0922000112', 'CUSTOMER', 1);
SET IDENTITY_INSERT Users OFF;
GO

INSERT INTO Languages (lang_code, country_name, flag_url, is_active, is_default) VALUES
('vi', N'Việt Nam',      '/assets/images/flags/vn.svg', 1, 1),
('en', N'United States', '/assets/images/flags/us.svg', 1, 0);

INSERT INTO SystemSettings (setting_key, setting_value) VALUES
('site_title', N'Starlight View Cinema (SVC) - Trải Nghiệm Điện Ảnh Đỉnh Cao');

INSERT INTO PricingRules (rule_code, rule_name, rule_name_en, rule_type, condition_key, adjustment_type, adjustment_value) VALUES
('EARLY_BIRD',  N'Suất chiếu sớm trước 10:00',       N'Early Bird (before 10:00)',    'TIME_SLOT', 'EARLY_BIRD',  'FIXED', -15000.00),
('LATE_NIGHT',  N'Suất chiếu khuya sau 22:00',       N'Late Night (after 22:00)',     'TIME_SLOT', 'LATE_NIGHT',  'FIXED', -10000.00),
('WEEKDAY',     N'Ưu đãi ngày thường (T2–T5)',       N'Weekday Saver (Mon–Thu)',      'DAY_TYPE',  'WEEKDAY',     'FIXED', -10000.00),
('WEEKEND',     N'Phụ thu cuối tuần (T6–CN)',        N'Weekend Surcharge (Fri–Sun)',  'DAY_TYPE',  'WEEKEND',     'FIXED',  15000.00),
('U22_STUDENT', N'Ưu đãi U22 / Học sinh - Sinh viên', N'U22 / Student Discount',      'AUDIENCE',  'U22_STUDENT', 'FIXED', -20000.00);
GO

INSERT INTO BannedWords (pattern, match_type, category, severity) VALUES
-- VI_PROFANITY (WORD)
(N'cac', 'WORD', 'VI_PROFANITY', 3),
(N'cak', 'WORD', 'VI_PROFANITY', 3),
(N'cặc', 'WORD', 'VI_PROFANITY', 3),
(N'lon', 'WORD', 'VI_PROFANITY', 3),
(N'lồn', 'WORD', 'VI_PROFANITY', 3),
(N'loz', 'WORD', 'VI_PROFANITY', 3),
(N'l0n', 'WORD', 'VI_PROFANITY', 3),
(N'buom', 'WORD', 'VI_PROFANITY', 3),
(N'bướm', 'WORD', 'VI_PROFANITY', 3),
(N'buoi', 'WORD', 'VI_PROFANITY', 3),
(N'buồi', 'WORD', 'VI_PROFANITY', 3),
(N'dai', 'WORD', 'VI_PROFANITY', 3),
(N'dái', 'WORD', 'VI_PROFANITY', 3),
(N'dit', 'WORD', 'VI_PROFANITY', 3),
(N'địt', 'WORD', 'VI_PROFANITY', 3),
(N'đit', 'WORD', 'VI_PROFANITY', 3),
(N'du', 'WORD', 'VI_PROFANITY', 3),
(N'đụ', 'WORD', 'VI_PROFANITY', 3),
(N'dm', 'WORD', 'VI_PROFANITY', 2),
(N'đm', 'WORD', 'VI_PROFANITY', 2),
(N'dmm', 'WORD', 'VI_PROFANITY', 3),
(N'đmm', 'WORD', 'VI_PROFANITY', 3),
(N'dcm', 'WORD', 'VI_PROFANITY', 3),
(N'đcm', 'WORD', 'VI_PROFANITY', 3),
(N'dkm', 'WORD', 'VI_PROFANITY', 3),
(N'đkm', 'WORD', 'VI_PROFANITY', 3),
(N'vcl', 'WORD', 'VI_PROFANITY', 2),
(N'vl', 'WORD', 'VI_PROFANITY', 2),
(N'vkl', 'WORD', 'VI_PROFANITY', 2),
(N'cc', 'WORD', 'VI_PROFANITY', 2),
(N'cl', 'WORD', 'VI_PROFANITY', 2),
(N'clm', 'WORD', 'VI_PROFANITY', 3),
(N'cmm', 'WORD', 'VI_PROFANITY', 3),
(N'cmn', 'WORD', 'VI_PROFANITY', 2),
(N'cdmm', 'WORD', 'VI_PROFANITY', 3),
(N'deo', 'WORD', 'VI_PROFANITY', 2),
(N'đéo', 'WORD', 'VI_PROFANITY', 2),
(N'đĩ', 'WORD', 'VI_PROFANITY', 3),
(N'cave', 'WORD', 'VI_PROFANITY', 2),
(N'nung', 'WORD', 'VI_PROFANITY', 2),
(N'nứng', 'WORD', 'VI_PROFANITY', 2),
(N'dam', 'WORD', 'VI_PROFANITY', 2),
(N'dâm', 'WORD', 'VI_PROFANITY', 2),
(N'chich', 'WORD', 'VI_PROFANITY', 3),
(N'chịch', 'WORD', 'VI_PROFANITY', 3),
(N'xoac', 'WORD', 'VI_PROFANITY', 3),
(N'xoạc', 'WORD', 'VI_PROFANITY', 3),
(N'cut', 'WORD', 'VI_PROFANITY', 2),
(N'cứt', 'WORD', 'VI_PROFANITY', 2),
(N'đái', 'WORD', 'VI_PROFANITY', 2),
-- VI_PROFANITY (PHRASE)
(N'con di', 'PHRASE', 'VI_PROFANITY', 3),
(N'con cac', 'PHRASE', 'VI_PROFANITY', 3),
(N'cai lon', 'PHRASE', 'VI_PROFANITY', 3),
(N'dit me', 'PHRASE', 'VI_PROFANITY', 3),
(N'du ma', 'PHRASE', 'VI_PROFANITY', 3),
(N'du me', 'PHRASE', 'VI_PROFANITY', 3),
(N'me may', 'PHRASE', 'VI_PROFANITY', 3),
(N'bo may', 'PHRASE', 'VI_PROFANITY', 2),
(N'cha may', 'PHRASE', 'VI_PROFANITY', 2),
(N'oc cho', 'PHRASE', 'VI_PROFANITY', 3),
(N'suc vat', 'PHRASE', 'VI_PROFANITY', 3),
(N'khon nan', 'PHRASE', 'VI_PROFANITY', 2),
(N'mat day', 'PHRASE', 'VI_PROFANITY', 2),
(N'do cho', 'PHRASE', 'VI_PROFANITY', 3),
(N'thang cho', 'PHRASE', 'VI_PROFANITY', 3),
(N'con cho', 'PHRASE', 'VI_PROFANITY', 3),
(N'ngu nhu cho', 'PHRASE', 'VI_PROFANITY', 3),
(N'vai lon', 'PHRASE', 'VI_PROFANITY', 3),
(N'vai cac', 'PHRASE', 'VI_PROFANITY', 3),
(N'do di', 'PHRASE', 'VI_PROFANITY', 3),
(N'lam tinh', 'PHRASE', 'VI_PROFANITY', 3),
(N'bu cu', 'PHRASE', 'VI_PROFANITY', 3),
(N'liem lon', 'PHRASE', 'VI_PROFANITY', 3),
(N'choi gai', 'PHRASE', 'VI_PROFANITY', 3),
-- EN_PROFANITY (WORD & PHRASE)
(N'fuck', 'WORD', 'EN_PROFANITY', 3),
(N'fck', 'WORD', 'EN_PROFANITY', 3),
(N'fuk', 'WORD', 'EN_PROFANITY', 3),
(N'fucker', 'WORD', 'EN_PROFANITY', 3),
(N'fucking', 'WORD', 'EN_PROFANITY', 3),
(N'motherfucker', 'WORD', 'EN_PROFANITY', 3),
(N'shit', 'WORD', 'EN_PROFANITY', 2),
(N'bullshit', 'WORD', 'EN_PROFANITY', 2),
(N'bitch', 'WORD', 'EN_PROFANITY', 3),
(N'btch', 'WORD', 'EN_PROFANITY', 3),
(N'dick', 'WORD', 'EN_PROFANITY', 3),
(N'cock', 'WORD', 'EN_PROFANITY', 3),
(N'pussy', 'WORD', 'EN_PROFANITY', 3),
(N'cunt', 'WORD', 'EN_PROFANITY', 3),
(N'asshole', 'WORD', 'EN_PROFANITY', 3),
(N'bastard', 'WORD', 'EN_PROFANITY', 2),
(N'slut', 'WORD', 'EN_PROFANITY', 3),
(N'whore', 'WORD', 'EN_PROFANITY', 3),
(N'porn', 'WORD', 'EN_PROFANITY', 2),
(N'hentai', 'WORD', 'EN_PROFANITY', 2),
(N'blowjob', 'WORD', 'EN_PROFANITY', 3),
(N'handjob', 'WORD', 'EN_PROFANITY', 3),
(N'masturbate', 'WORD', 'EN_PROFANITY', 3),
(N'nigger', 'WORD', 'EN_PROFANITY', 3),
(N'faggot', 'WORD', 'EN_PROFANITY', 3),
-- OBSCENE_SYMBOL (SYMBOL_REGEX)
(N'3\s*={1,}\s*[dD]', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'8\s*={1,}\s*[dD]', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'[cC]\s*={1,}\s*3', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'[bB]\s*={1,}\s*[dD]', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'\(\s*\.\s*[yY]\s*\.\s*\)', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'\(\s*\.\s*\)\s*\(\s*\.\s*\)', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'\(\s*_\s*\|\s*_\s*\)', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'\(\s*o\s*\)\s*\(\s*o\s*\)', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'(?<![\p{L}\p{N}])c[*@!$#._\-]+c(?![\p{L}\p{N}])', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'(?<![\p{L}\p{N}])l[*@!$#._\-]+n(?![\p{L}\p{N}])', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'(?<![\p{L}\p{N}])b[*@!$#._\-]{1,3}m(?![\p{L}\p{N}])', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'(?<![\p{L}\p{N}])d[*@!$#._\-]+i(?![\p{L}\p{N}])', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'(?<![\p{L}\p{N}])[dđ][*@!$#._\-]+t(?![\p{L}\p{N}])', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'(?<![\p{L}\p{N}])f[*@!$#._\-]+c[*@!$#._\-]*k(?![\p{L}\p{N}])', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'(?<![\p{L}\p{N}])sh[*@!$#._\-]+t(?![\p{L}\p{N}])', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'(?<![\p{L}\p{N}])b[*@!$#._\-]+tch(?![\p{L}\p{N}])', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'🖕', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'🍆\s*💦', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3),
(N'🍑\s*💦', 'SYMBOL_REGEX', 'OBSCENE_SYMBOL', 3);
GO

-- ================================================================
-- SEED DATA: Movies (19 movies), MovieTranslations, MovieGallery, MovieCast
-- ================================================================
SET IDENTITY_INSERT Movies ON;
INSERT INTO Movies (movie_id, title, english_title, genre, duration, release_date, end_date, director, cast, description, poster_url, backdrop_url, trailer_url, age_rating, formats, status, language, country) VALUES
(1, N'Vũ Trụ Vô Tận: Điểm Kỳ Dị', N'Infinite Horizon: Singularity', N'Khoa Học Viễn Tưởng, Phiêu Lưu', 142, '2026-12-01', '2027-01-15', N'Nguyễn Quang Dũng', N'Trần Bảo Sơn, Minh Hằng, Liên Bỉnh Phát',
 N'Đoàn thám hiểm không gian SVC-09 vượt qua lỗ sâu nhân tạo để tìm hành tinh mới, nhưng lại đối mặt với bí ẩn thời gian làm đảo lộn thực tại.',
 N'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=zSWdZVtXT7E', 'T13', 'IMAX, 3D, 2D', 'NOW_SHOWING', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(2, N'Mật Danh Bóng Đêm', N'Codename: Nightfall', N'Hành Động, Giật Gân', 124, '2026-12-02', '2027-01-20', N'Lê Văn Kiệt', N'Ngô Thanh Vân, Johnny Trí Nguyễn, Kiều Minh Tuấn',
 N'Một cựu đặc vụ buộc phải tái xuất giữa lòng Sài Gòn về đêm khi mạng lưới dữ liệu an ninh quốc gia bị đánh cắp trong tích tắc.',
 N'https://images.unsplash.com/photo-1519608487953-e999c86e7455?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=TcMBFSGVi1c', 'T16', '3D, 2D', 'NOW_SHOWING', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(3, N'Mùa Thu Không Quên', N'Unforgettable Autumn', N'Tâm Lý, Tình Cảm', 118, '2026-12-03', '2027-01-25', N'Phan Gia Nhật Linh', N'Kaity Nguyễn, Anh Tú Atus, Hồng Ánh',
 N'Hai nghệ sĩ trẻ tình cờ gặp lại nhau tại Hà Nội vào những ngày cuối thu, cùng mở lại những lá thư viết tay bị thất lạc suốt mười năm.',
 N'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1509198397868-475647b2a1e5?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=0pdqf4P9MB8', 'T13', '2D', 'NOW_SHOWING', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(4, N'Vương Quốc Mây Trắng', N'Kingdom of White Clouds', N'Hoạt Hình, Gia Đình', 102, '2026-12-03', '2027-01-30', N'Takahashi Kenji', N'Lâm Vỹ Dạ, Jun Phạm, Bé Bảo Ngọc',
 N'Cô bé Mây cùng chú rồng nhỏ băng qua bảy tầng mây để tìm lại ngọn gió mùa xuân bị đánh cắp khỏi thung lũng cổ tích.',
 N'https://images.unsplash.com/photo-1534447677768-be436bb09401?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=ByXuk9QqQkk', 'P', '3D, 2D', 'NOW_SHOWING', N'Tiếng Việt - Lồng tiếng', N'Nhật Bản - Việt Nam'),

(5, N'Ngôi Nhà Bên Rừng Sương', N'House by the Misty Woods', N'Kinh Dị, Bí Ẩn', 115, '2026-12-04', '2027-01-28', N'Trần Hữu Tấn', N'Quang Tuấn, Rima Thanh Vy, Hoàng Phúc',
 N'Chuyến nghỉ dưỡng tại căn biệt thự gỗ giữa rừng thông Đà Lạt biến thành cơn ác mộng khi từng thành viên nghe thấy tiếng gõ cửa lúc nửa đêm.',
 N'https://images.unsplash.com/photo-1509248961158-e54f6934749c?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=V6wWKNij_1M', 'T18', '4DX, 2D', 'NOW_SHOWING', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(6, N'Huyền Thoại Rồng Băng', N'Legend of the Frost Dragon', N'Giả Tưởng, Hành Động', 132, '2026-12-29', '2027-03-15', N'Victor Vũ', N'Quốc Huy, Đinh Ngọc Diệp, Thuận Nguyễn',
 N'Khi mùa đông vĩnh cửu bao trùm phương Bắc, một hiệp sĩ trẻ phải đánh thức rồng băng cổ đại để bảo vệ vương thành khỏi bóng tối.',
 N'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=EXeTwQWrcwY', 'T13', 'IMAX, 3D, 2D', 'COMING_SOON', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(7, N'Bản Giao Hưởng Đêm Giáng Sinh', N'Christmas Eve Symphony', N'Âm Nhạc, Gia Đình', 110, '2026-12-30', '2027-03-10', N'Charlie Nguyễn', N'Isaac, Phương Mỹ Chi, Nghệ sĩ Thành Lộc',
 N'Dàn nhạc giao hưởng nhí chạy đua với thời gian để kịp hoàn thành buổi hòa nhạc thiện nguyện đúng khoảnh khắc chuông Giáng Sinh ngân vang.',
 N'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=u2NuUVbfzmA', 'P', '2D', 'COMING_SOON', N'Tiếng Việt - Lồng tiếng', N'Việt Nam'),

(8, N'Chiến Binh Thép: Khởi Nguyên', N'Iron Vanguard: Genesis', N'Hành Động, Khoa Học Viễn Tưởng', 148, '2026-12-31', '2027-03-25', N'Marcus Vance', N'Chris Evans, Gemma Chan, Trương Thế Vinh',
 N'Thế hệ chiến binh cơ khí đầu tiên được kích hoạt nhằm ngăn chặn trí tuệ nhân tạo nổi loạn trên trạm quỹ đạo.',
 N'https://images.unsplash.com/photo-1535016120720-40c646be5580?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1536440136628-849c177e76a1?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=Way9Dexny3w', 'T16', 'IMAX, 4DX, 2D', 'COMING_SOON', N'Tiếng Anh - Phụ đề Tiếng Việt', N'Hoa Kỳ'),

(9, N'Chuyến Tàu Xuyên Đêm', N'Midnight Express 2099', N'Bí Ẩn, Giật Gân', 126, '2027-01-01', '2027-04-01', N'Hàm Trần', N'Thái Hòa, Phương Anh Đào, Quốc Trường',
 N'Trên chuyến tàu siêu tốc xuyên lục địa không điểm dừng, mười hai hành khách phát hiện mỗi người đều nắm giữ một mảnh ghép của vụ án mất tích.',
 N'https://images.unsplash.com/photo-1474487548417-781cb71495f3?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1509198397868-475647b2a1e5?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=YoHD9XEInc0', 'T16', '4DX, 2D', 'COMING_SOON', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam'),

(10, N'Pháo Hoa Đêm Giao Thừa', N'New Year Fireworks', N'Hài Hước, Tình Cảm', 116, '2027-01-02', '2027-04-10', N'Vũ Ngọc Đãng', N'Trấn Thành, Ninh Dương Lan Ngọc, Tuấn Trần',
 N'Ba gia đình xa lạ bị kẹt cùng nhau tại sân thượng khách sạn ven sông đúng đêm giao thừa, tạo nên chuỗi tình huống dở khóc dở cười đầy ấm áp.',
 N'https://images.unsplash.com/photo-1467810563316-b5476525c0f9?auto=format&fit=crop&w=700&q=80',
 N'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?auto=format&fit=crop&w=1600&q=80',
 N'https://www.youtube.com/watch?v=2LqzF5WauAw', 'K', '2D', 'COMING_SOON', N'Tiếng Việt - Phụ đề Tiếng Anh', N'Việt Nam');

SET IDENTITY_INSERT Movies OFF;
GO

SET IDENTITY_INSERT Movies ON;
INSERT INTO Movies (movie_id, title, english_title, genre, duration, release_date, end_date, director, cast, description, poster_url, backdrop_url, trailer_url, age_rating, formats, status, language, country) VALUES
    (11, N'Hành Trình Cánh Buồm Xanh', N'The Emerald Sail Voyage', N'Phiêu Lưu, Gia Đình', 105, '2026-12-02', '2027-01-31',
     N'Lê Minh Quân', N'Bảo An, Gia Huy, NSƯT Thành Lộc',
     N'Cậu bé Hải Đăng cùng chú vẹt biển thông minh giương buồm ra khơi tìm lại ngọn hải đăng cổ thất lạc giữa đại dương xanh.',
     'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1505118380757-91f5f5632de0?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/embed/dQw4w9WgXcQ', 'P', '2D, 3D', 'NOW_SHOWING', N'Tiếng Việt', N'Việt Nam'),

    (12, N'Giai Điệu Mùa Hè', N'Summer Melody', N'Hoạt Hình, Gia Đình', 98, '2026-12-03', '2027-01-31',
     N'Nguyễn Thảo Vy', N'Khánh An, Minh Khang, Thu Trang',
     N'Nhóm bạn nhỏ ở thị trấn ven biển lập ban nhạc nhí để cứu lấy lễ hội âm nhạc truyền thống trước khi mùa hè khép lại.',
     'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1507838153414-b4b713384a76?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/embed/dQw4w9WgXcQ', 'P', '2D', 'NOW_SHOWING', N'Lồng Tiếng Việt', N'Nhật Bản'),

    (13, N'Bí Mật Khu Rừng Đom Đóm', N'Secret of Firefly Forest', N'Hoạt Hình, Phiêu Lưu', 102, '2026-12-04', '2027-01-31',
     N'Trần Hoàng Nam', N'Bé Miu, Quang Tuấn, Lan Ngọc',
     N'Khi ánh sáng đom đóm dần tắt, hai chị em bước vào khu rừng cổ tích để giải cứu linh hồn mùa xuân đang ngủ quên.',
     'https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/embed/dQw4w9WgXcQ', 'K', '2D, 3D', 'NOW_SHOWING', N'Phụ Đề / Lồng Tiếng', N'Hàn Quốc'),

    (14, N'Đường Đua Ánh Sáng', N'Velocity of Light', N'Hành Động, Khoa Học Viễn Tưởng', 126, '2026-12-04', '2027-01-31',
     N'Charlie Nguyễn', N'Johnny Trí Nguyễn, Ngô Thanh Vân, Tuấn Trần',
     N'Trong giải đua xe lượng tử xuyên thành phố tương lai, tay đua số 07 phải phá vỡ âm mưu thao túng hệ thống năng lượng.',
     'https://images.unsplash.com/photo-1511919884226-fd3cad34687c?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/embed/dQw4w9WgXcQ', 'T13', 'IMAX, 4DX, 2D', 'NOW_SHOWING', N'Tiếng Anh - Phụ Đề Việt', N'Mỹ'),

    (15, N'Bản Giao Hưởng Thời Gian', N'Symphony of Time', N'Tâm Lý, Tình Cảm', 114, '2026-12-05', '2027-01-31',
     N'Phan Gia Nhật Linh', N'Kaity Nguyễn, Quốc Anh, Hồng Đào',
     N'Một nghệ sĩ dương cầm tình cờ tìm thấy cuốn nhật ký viết năm 1998, mở ra mối liên kết kỳ diệu vượt qua hai thập kỷ.',
     'https://images.unsplash.com/photo-1520523839897-bd0b52f945a0?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1511379938547-c1f69419868d?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/embed/dQw4w9WgXcQ', 'T13', '2D', 'NOW_SHOWING', N'Tiếng Việt', N'Việt Nam'),

    (16, N'Kẻ Săn Dấu Vết', N'The Trace Hunter', N'Hành Động, Giật Gân', 128, '2026-12-05', '2027-01-31',
     N'Victor Vũ', N'Quách Ngọc Ngoan, Thuận Nguyễn, Rima Thanh Vy',
     N'Một cựu điều tra viên pháp y buộc phải tái xuất khi hàng loạt vụ mất tích bí ẩn lặp lại đúng hồ sơ vụ án 10 năm trước.',
     'https://images.unsplash.com/photo-1509347528160-9a9e33742cdb?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/embed/dQw4w9WgXcQ', 'T16', '3D, 2D', 'NOW_SHOWING', N'Tiếng Anh - Phụ Đề Việt', N'Mỹ'),

    (17, N'Hồ Sơ Mật Đêm Đông', N'Winter Night Dossier', N'Bí Ẩn, Giật Gân', 121, '2026-12-06', '2027-01-31',
     N'Park Chan-Ho', N'Lee Min-Ho, Kim Go-Eun, Park Hae-Soo',
     N'Trên chuyến tàu cao tốc bị cô lập bởi bão tuyết, một mật vụ phát hiện chiếc vali chứa danh sách nội gián đang nằm trong toa hành khách.',
     'https://images.unsplash.com/photo-1485846234645-a62644f84728?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/embed/dQw4w9WgXcQ', 'T16', '2D', 'NOW_SHOWING', N'Tiếng Hàn - Phụ Đề Việt', N'Hàn Quốc'),

    (18, N'Bóng Ma Nhà Hát Cổ', N'Phantom of the Old Theater', N'Kinh Dị, Bí Ẩn', 112, '2026-12-06', '2027-01-31',
     N'Lưu Thành Luân', N'Quang Tuấn, Phương Anh Đào, Hạnh Thúy',
     N'Đoàn kịch trẻ phục dựng vở diễn bị nguyền rủa tại nhà hát bỏ hoang trăm năm tuổi và đánh thức thế lực ẩn sau tấm màn nhung.',
     'https://images.unsplash.com/photo-1503095396549-807759245b35?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1514306191717-452ec28c7814?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/embed/dQw4w9WgXcQ', 'T18', '4DX, 2D', 'NOW_SHOWING', N'Tiếng Việt', N'Việt Nam'),

    (19, N'Lời Nguyền Phòng Số 9', N'Curse of Room 9', N'Kinh Dị, Giật Gân', 109, '2026-12-06', '2027-01-31',
     N'James Wan-Minh', N'Thiên An, Quốc Trường, Lâm Thanh Mỹ',
     N'Mỗi vị khách nhận chìa khóa phòng số 9 ở khách sạn vùng cao đều nghe thấy tiếng gõ cửa đúng 03:09 sáng cùng ký ức kinh hoàng.',
     'https://images.unsplash.com/photo-1509248961158-e54f6934749c?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1505635552518-3448ff116af3?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/embed/dQw4w9WgXcQ', 'T18', '2D', 'NOW_SHOWING', N'Tiếng Việt', N'Việt Nam');
SET IDENTITY_INSERT Movies OFF;
GO

SET IDENTITY_INSERT Movies ON;
INSERT INTO Movies (movie_id, title, english_title, genre, duration, release_date, end_date, director, cast, description, poster_url, backdrop_url, trailer_url, age_rating, formats, status, language, country) VALUES
    (20, N'Hành Tinh Bão Tố', N'Stormbound Horizon', N'Khoa Học Viễn Tưởng, Phiêu Lưu', 136, '2027-01-03', '2027-04-20',
     N'Denis Villeneuve', N'Timothée Chalamet, Zendaya, Rebecca Ferguson',
     N'Phi hành đoàn cuối cùng vượt qua vành đai bão từ để tìm kiếm tín hiệu sự sống trên hành tinh ngoài hệ mặt trời.',
     'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/watch?v=Way9Dexny3w', 'T13', 'IMAX, 3D, 2D', 'COMING_SOON', N'Tiếng Anh - Phụ đề Việt', N'Mỹ'),

    (21, N'Mật Mã Rừng Thẳm', N'Deep Jungle Cipher', N'Hành Động, Bí Ẩn', 124, '2027-01-04', '2027-04-25',
     N'Victor Vũ', N'Quốc Huy, Đinh Ngọc Diệp, Thuận Nguyễn',
     N'Nhà khảo cổ trẻ lần theo mật mã cổ khắc trên bia đá giữa rừng nguyên sinh và chạm trán tổ chức săn cổ vật.',
     'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/watch?v=EXeTwQWrcwY', 'T16', '4DX, 2D', 'COMING_SOON', N'Tiếng Việt - Phụ đề Anh', N'Việt Nam'),

    (22, N'Vũ Điệu Ánh Trăng', N'Moonlight Waltz', N'Tình Cảm, Âm Nhạc', 112, '2027-01-05', '2027-04-30',
     N'Phan Gia Nhật Linh', N'Kaity Nguyễn, Anh Tú Atus, Hồng Đào',
     N'Hai nghệ sĩ ba-lê gặp lại nhau tại nhà hát lớn sau nhiều năm xa cách để cùng dựng lại vở diễn định mệnh.',
     'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1507838153414-b4b713384a76?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/watch?v=u2NuUVbfzmA', 'P', '2D', 'COMING_SOON', N'Tiếng Việt', N'Việt Nam'),

    (23, N'Xưởng Chế Tạo Phép Thuật', N'Clockwork Wonder', N'Hoạt Hình, Gia Đình', 100, '2027-01-06', '2027-05-10',
     N'Takahashi Kenji', N'Lâm Vỹ Dạ, Jun Phạm, Bảo Ngọc',
     N'Cô bé thợ đồng hồ tình cờ đánh thức chú robot bằng đồng biết kể chuyện, mở ra cuộc phiêu lưu khắp thành phố bay.',
     'https://images.unsplash.com/photo-1534447677768-be436bb09401?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/watch?v=2LqzF5WauAw', 'P', '3D, 2D', 'COMING_SOON', N'Lồng Tiếng Việt', N'Nhật Bản'),

    (24, N'Bóng Đêm Sân Ga', N'Midnight Platform', N'Giật Gân, Tâm Lý', 119, '2027-01-07', '2027-05-20',
     N'Hàm Trần', N'Thái Hòa, Phương Anh Đào, Quang Tuấn',
     N'Chuyến tàu cuối cùng lúc 00:00 dừng tại sân ga bỏ hoang kéo bảy hành khách vào trò chơi sinh tồn nghẹt thở.',
     'https://images.unsplash.com/photo-1474487548417-781cb71495f3?auto=format&fit=crop&w=700&q=80',
     'https://images.unsplash.com/photo-1509198397868-475647b2a1e5?auto=format&fit=crop&w=1400&q=80',
     'https://www.youtube.com/watch?v=YoHD9XEInc0', 'T18', '2D', 'COMING_SOON', N'Tiếng Việt - Phụ đề Anh', N'Việt Nam');
SET IDENTITY_INSERT Movies OFF;
GO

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
(10, 'en', N'New Year Fireworks',            N'Comedy, Romance',         N'Three strangers and their families get snowed in on a riverside rooftop on New Year Eve, sparking hilarious warmth.', N'Vu Ngoc Dang', N'Tran Thanh, Ninh Duong Lan Ngoc, Tuan Tran'),
(20, 'en', N'Stormbound Horizon',            N'Sci-Fi, Adventure',       N'The last crew crosses a magnetic storm belt to search for life signals on an exoplanet.', N'Denis Villeneuve', N'Timothee Chalamet, Zendaya, Rebecca Ferguson'),
(21, 'en', N'Deep Jungle Cipher',            N'Action, Mystery',         N'A young archaeologist follows ancient stone ciphers deep in the rainforest and confronts relic hunters.', N'Victor Vu', N'Quoc Huy, Dinh Ngoc Diep, Thuan Nguyen'),
(22, 'en', N'Moonlight Waltz',               N'Romance, Music',          N'Two ballet artists reunite at the grand theater after years apart to restage a fateful performance.', N'Phan Gia Nhat Linh', N'Kaity Nguyen, Anh Tu Atus, Hong Dao'),
(23, 'en', N'Clockwork Wonder',              N'Animation, Family',       N'A young clockmaker awakens a storytelling brass robot, launching an adventure across a floating city.', N'Takahashi Kenji', N'Lam Vy Da, Jun Pham, Bao Ngoc'),
(24, 'en', N'Midnight Platform',             N'Thriller, Drama',         N'The final 00:00 train halts at an abandoned platform, pulling seven passengers into a tense survival game.', N'Ham Tran', N'Thai Hoa, Phuong Anh Dao, Quang Tuan');
GO

INSERT INTO MovieTranslations (movie_id, lang_code, title, genre, description)
SELECT v.movie_id, 'en', v.title, v.genre, v.description
FROM (VALUES
    (11, N'The Emerald Sail Voyage', N'Adventure, Family', N'Young Hai Dang and his clever sea parrot set sail across the azure ocean in search of a lost ancient lighthouse.'),
    (12, N'Summer Melody', N'Animation, Family', N'A group of coastal town kids forms a junior band to save their beloved traditional music festival before summer ends.'),
    (13, N'Secret of Firefly Forest', N'Animation, Adventure', N'As the fireflies dim, two sisters enter an enchanted forest to awaken the sleeping spirit of spring.'),
    (14, N'Velocity of Light', N'Action, Sci-Fi', N'In a futuristic quantum street race, driver 07 uncovers a high-stakes conspiracy behind the city power grid.'),
    (15, N'Symphony of Time', N'Drama, Romance', N'A concert pianist discovers a 1998 diary that weaves an unforgettable connection across two decades.'),
    (16, N'The Trace Hunter', N'Action, Thriller', N'A former forensic investigator returns to duty when a string of disappearances mirrors an unsolved case from ten years ago.'),
    (17, N'Winter Night Dossier', N'Mystery, Thriller', N'Trapped aboard a snowbound express train, an agent must track a hidden mole carrying a classified briefcase.'),
    (18, N'Phantom of the Old Theater', N'Horror, Mystery', N'A theater troupe revives a cursed play inside a century-old opera house, awakening something behind the velvet curtain.'),
    (19, N'Curse of Room 9', N'Horror, Thriller', N'Every guest who checks into Room 9 at a misty highland hotel hears three knocks at 3:09 AM.')
) AS v(movie_id, title, genre, description)
WHERE NOT EXISTS (
    SELECT 1 FROM MovieTranslations mt WHERE mt.movie_id = v.movie_id AND mt.lang_code = 'en'
);
GO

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
-- SEED DATA: Rooms (10 rooms), Seats, Combos
-- ================================================================
SET IDENTITY_INSERT Rooms ON;
INSERT INTO Rooms (room_id, room_name, room_type, total_rows, total_cols, status) VALUES
(1,  N'Phòng chiếu số 1 (2D)',   '2D',   12, 16, 1),
(2,  N'Phòng chiếu số 2 (2D)',   '2D',   12, 16, 1),
(3,  N'Phòng chiếu số 3 (2D)',   '2D',   12, 16, 1),
(4,  N'Phòng chiếu số 4 (2D)',   '2D',   11, 16, 1),
(5,  N'Phòng chiếu số 5 (3D)',   '3D',   10, 14, 1),
(6,  N'Phòng chiếu số 6 (3D)',   '3D',   10, 14, 1),
(7,  N'Phòng chiếu số 7 (3D)',   '3D',   10, 14, 1),
(8,  N'Phòng chiếu số 8 (IMAX)', 'IMAX', 10, 25, 1),
(9,  N'Phòng chiếu số 9 (4DX)',  '4DX',   8, 12, 1),
(10, N'Phòng chiếu số 10 (4DX)', '4DX',   8, 12, 1);
SET IDENTITY_INSERT Rooms OFF;
GO

SET IDENTITY_INSERT Seats ON;
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1, 1, 'A', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (2, 1, 'A', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (3, 1, 'A', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (4, 1, 'A', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (5, 1, 'A', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (6, 1, 'A', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (7, 1, 'A', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (8, 1, 'A', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (9, 1, 'A', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (10, 1, 'A', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (11, 1, 'A', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (12, 1, 'A', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (13, 1, 'A', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (14, 1, 'A', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (15, 1, 'A', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (16, 1, 'A', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (17, 1, 'B', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (18, 1, 'B', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (19, 1, 'B', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (20, 1, 'B', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (21, 1, 'B', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (22, 1, 'B', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (23, 1, 'B', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (24, 1, 'B', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (25, 1, 'B', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (26, 1, 'B', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (27, 1, 'B', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (28, 1, 'B', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (29, 1, 'B', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (30, 1, 'B', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (31, 1, 'B', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (32, 1, 'B', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (33, 1, 'C', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (34, 1, 'C', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (35, 1, 'C', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (36, 1, 'C', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (37, 1, 'C', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (38, 1, 'C', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (39, 1, 'C', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (40, 1, 'C', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (41, 1, 'C', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (42, 1, 'C', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (43, 1, 'C', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (44, 1, 'C', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (45, 1, 'C', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (46, 1, 'C', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (47, 1, 'C', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (48, 1, 'C', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (49, 1, 'D', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (50, 1, 'D', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (51, 1, 'D', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (52, 1, 'D', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (53, 1, 'D', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (54, 1, 'D', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (55, 1, 'D', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (56, 1, 'D', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (57, 1, 'D', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (58, 1, 'D', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (59, 1, 'D', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (60, 1, 'D', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (61, 1, 'D', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (62, 1, 'D', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (63, 1, 'D', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (64, 1, 'D', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (65, 1, 'E', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (66, 1, 'E', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (67, 1, 'E', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (68, 1, 'E', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (69, 1, 'E', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (70, 1, 'E', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (71, 1, 'E', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (72, 1, 'E', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (73, 1, 'E', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (74, 1, 'E', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (75, 1, 'E', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (76, 1, 'E', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (77, 1, 'E', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (78, 1, 'E', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (79, 1, 'E', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (80, 1, 'E', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (81, 1, 'F', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (82, 1, 'F', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (83, 1, 'F', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (84, 1, 'F', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (85, 1, 'F', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (86, 1, 'F', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (87, 1, 'F', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (88, 1, 'F', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (89, 1, 'F', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (90, 1, 'F', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (91, 1, 'F', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (92, 1, 'F', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (93, 1, 'F', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (94, 1, 'F', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (95, 1, 'F', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (96, 1, 'F', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (97, 1, 'G', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (98, 1, 'G', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (99, 1, 'G', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (100, 1, 'G', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (101, 1, 'G', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (102, 1, 'G', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (103, 1, 'G', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (104, 1, 'G', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (105, 1, 'G', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (106, 1, 'G', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (107, 1, 'G', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (108, 1, 'G', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (109, 1, 'G', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (110, 1, 'G', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (111, 1, 'G', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (112, 1, 'G', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (113, 1, 'H', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (114, 1, 'H', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (115, 1, 'H', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (116, 1, 'H', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (117, 1, 'H', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (118, 1, 'H', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (119, 1, 'H', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (120, 1, 'H', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (121, 1, 'H', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (122, 1, 'H', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (123, 1, 'H', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (124, 1, 'H', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (125, 1, 'H', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (126, 1, 'H', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (127, 1, 'H', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (128, 1, 'H', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (129, 1, 'I', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (130, 1, 'I', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (131, 1, 'I', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (132, 1, 'I', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (133, 1, 'I', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (134, 1, 'I', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (135, 1, 'I', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (136, 1, 'I', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (137, 1, 'I', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (138, 1, 'I', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (139, 1, 'I', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (140, 1, 'I', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (141, 1, 'I', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (142, 1, 'I', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (143, 1, 'I', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (144, 1, 'I', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (145, 1, 'J', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (146, 1, 'J', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (147, 1, 'J', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (148, 1, 'J', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (149, 1, 'J', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (150, 1, 'J', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (151, 1, 'J', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (152, 1, 'J', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (153, 1, 'J', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (154, 1, 'J', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (155, 1, 'J', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (156, 1, 'J', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (157, 1, 'J', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (158, 1, 'J', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (159, 1, 'J', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (160, 1, 'J', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (161, 1, 'K', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (162, 1, 'K', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (163, 1, 'K', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (164, 1, 'K', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (165, 1, 'K', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (166, 1, 'K', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (167, 1, 'K', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (168, 1, 'K', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (169, 1, 'K', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (170, 1, 'K', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (171, 1, 'K', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (172, 1, 'K', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (173, 1, 'K', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (174, 1, 'K', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (175, 1, 'K', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (176, 1, 'K', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (177, 1, 'L', 1, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (178, 1, 'L', 2, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (179, 1, 'L', 3, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (180, 1, 'L', 4, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (181, 1, 'L', 5, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (182, 1, 'L', 6, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (183, 1, 'L', 7, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (184, 1, 'L', 8, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (185, 1, 'L', 9, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (186, 1, 'L', 10, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (187, 1, 'L', 11, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (188, 1, 'L', 12, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (189, 1, 'L', 13, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (190, 1, 'L', 14, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (191, 1, 'L', 15, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (192, 1, 'L', 16, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (193, 2, 'A', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (194, 2, 'A', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (195, 2, 'A', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (196, 2, 'A', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (197, 2, 'A', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (198, 2, 'A', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (199, 2, 'A', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (200, 2, 'A', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (201, 2, 'A', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (202, 2, 'A', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (203, 2, 'A', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (204, 2, 'A', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (205, 2, 'A', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (206, 2, 'A', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (207, 2, 'A', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (208, 2, 'A', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (209, 2, 'B', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (210, 2, 'B', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (211, 2, 'B', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (212, 2, 'B', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (213, 2, 'B', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (214, 2, 'B', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (215, 2, 'B', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (216, 2, 'B', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (217, 2, 'B', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (218, 2, 'B', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (219, 2, 'B', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (220, 2, 'B', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (221, 2, 'B', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (222, 2, 'B', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (223, 2, 'B', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (224, 2, 'B', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (225, 2, 'C', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (226, 2, 'C', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (227, 2, 'C', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (228, 2, 'C', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (229, 2, 'C', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (230, 2, 'C', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (231, 2, 'C', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (232, 2, 'C', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (233, 2, 'C', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (234, 2, 'C', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (235, 2, 'C', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (236, 2, 'C', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (237, 2, 'C', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (238, 2, 'C', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (239, 2, 'C', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (240, 2, 'C', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (241, 2, 'D', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (242, 2, 'D', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (243, 2, 'D', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (244, 2, 'D', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (245, 2, 'D', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (246, 2, 'D', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (247, 2, 'D', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (248, 2, 'D', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (249, 2, 'D', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (250, 2, 'D', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (251, 2, 'D', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (252, 2, 'D', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (253, 2, 'D', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (254, 2, 'D', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (255, 2, 'D', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (256, 2, 'D', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (257, 2, 'E', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (258, 2, 'E', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (259, 2, 'E', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (260, 2, 'E', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (261, 2, 'E', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (262, 2, 'E', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (263, 2, 'E', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (264, 2, 'E', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (265, 2, 'E', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (266, 2, 'E', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (267, 2, 'E', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (268, 2, 'E', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (269, 2, 'E', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (270, 2, 'E', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (271, 2, 'E', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (272, 2, 'E', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (273, 2, 'F', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (274, 2, 'F', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (275, 2, 'F', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (276, 2, 'F', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (277, 2, 'F', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (278, 2, 'F', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (279, 2, 'F', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (280, 2, 'F', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (281, 2, 'F', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (282, 2, 'F', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (283, 2, 'F', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (284, 2, 'F', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (285, 2, 'F', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (286, 2, 'F', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (287, 2, 'F', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (288, 2, 'F', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (289, 2, 'G', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (290, 2, 'G', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (291, 2, 'G', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (292, 2, 'G', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (293, 2, 'G', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (294, 2, 'G', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (295, 2, 'G', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (296, 2, 'G', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (297, 2, 'G', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (298, 2, 'G', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (299, 2, 'G', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (300, 2, 'G', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (301, 2, 'G', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (302, 2, 'G', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (303, 2, 'G', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (304, 2, 'G', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (305, 2, 'H', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (306, 2, 'H', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (307, 2, 'H', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (308, 2, 'H', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (309, 2, 'H', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (310, 2, 'H', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (311, 2, 'H', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (312, 2, 'H', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (313, 2, 'H', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (314, 2, 'H', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (315, 2, 'H', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (316, 2, 'H', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (317, 2, 'H', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (318, 2, 'H', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (319, 2, 'H', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (320, 2, 'H', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (321, 2, 'I', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (322, 2, 'I', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (323, 2, 'I', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (324, 2, 'I', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (325, 2, 'I', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (326, 2, 'I', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (327, 2, 'I', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (328, 2, 'I', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (329, 2, 'I', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (330, 2, 'I', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (331, 2, 'I', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (332, 2, 'I', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (333, 2, 'I', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (334, 2, 'I', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (335, 2, 'I', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (336, 2, 'I', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (337, 2, 'J', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (338, 2, 'J', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (339, 2, 'J', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (340, 2, 'J', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (341, 2, 'J', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (342, 2, 'J', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (343, 2, 'J', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (344, 2, 'J', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (345, 2, 'J', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (346, 2, 'J', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (347, 2, 'J', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (348, 2, 'J', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (349, 2, 'J', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (350, 2, 'J', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (351, 2, 'J', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (352, 2, 'J', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (353, 2, 'K', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (354, 2, 'K', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (355, 2, 'K', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (356, 2, 'K', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (357, 2, 'K', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (358, 2, 'K', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (359, 2, 'K', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (360, 2, 'K', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (361, 2, 'K', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (362, 2, 'K', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (363, 2, 'K', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (364, 2, 'K', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (365, 2, 'K', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (366, 2, 'K', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (367, 2, 'K', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (368, 2, 'K', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (369, 2, 'L', 1, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (370, 2, 'L', 2, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (371, 2, 'L', 3, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (372, 2, 'L', 4, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (373, 2, 'L', 5, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (374, 2, 'L', 6, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (375, 2, 'L', 7, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (376, 2, 'L', 8, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (377, 2, 'L', 9, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (378, 2, 'L', 10, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (379, 2, 'L', 11, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (380, 2, 'L', 12, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (381, 2, 'L', 13, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (382, 2, 'L', 14, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (383, 2, 'L', 15, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (384, 2, 'L', 16, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (385, 3, 'A', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (386, 3, 'A', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (387, 3, 'A', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (388, 3, 'A', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (389, 3, 'A', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (390, 3, 'A', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (391, 3, 'A', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (392, 3, 'A', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (393, 3, 'A', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (394, 3, 'A', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (395, 3, 'A', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (396, 3, 'A', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (397, 3, 'A', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (398, 3, 'A', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (399, 3, 'A', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (400, 3, 'A', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (401, 3, 'B', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (402, 3, 'B', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (403, 3, 'B', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (404, 3, 'B', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (405, 3, 'B', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (406, 3, 'B', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (407, 3, 'B', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (408, 3, 'B', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (409, 3, 'B', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (410, 3, 'B', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (411, 3, 'B', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (412, 3, 'B', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (413, 3, 'B', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (414, 3, 'B', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (415, 3, 'B', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (416, 3, 'B', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (417, 3, 'C', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (418, 3, 'C', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (419, 3, 'C', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (420, 3, 'C', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (421, 3, 'C', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (422, 3, 'C', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (423, 3, 'C', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (424, 3, 'C', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (425, 3, 'C', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (426, 3, 'C', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (427, 3, 'C', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (428, 3, 'C', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (429, 3, 'C', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (430, 3, 'C', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (431, 3, 'C', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (432, 3, 'C', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (433, 3, 'D', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (434, 3, 'D', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (435, 3, 'D', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (436, 3, 'D', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (437, 3, 'D', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (438, 3, 'D', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (439, 3, 'D', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (440, 3, 'D', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (441, 3, 'D', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (442, 3, 'D', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (443, 3, 'D', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (444, 3, 'D', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (445, 3, 'D', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (446, 3, 'D', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (447, 3, 'D', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (448, 3, 'D', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (449, 3, 'E', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (450, 3, 'E', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (451, 3, 'E', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (452, 3, 'E', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (453, 3, 'E', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (454, 3, 'E', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (455, 3, 'E', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (456, 3, 'E', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (457, 3, 'E', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (458, 3, 'E', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (459, 3, 'E', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (460, 3, 'E', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (461, 3, 'E', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (462, 3, 'E', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (463, 3, 'E', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (464, 3, 'E', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (465, 3, 'F', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (466, 3, 'F', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (467, 3, 'F', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (468, 3, 'F', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (469, 3, 'F', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (470, 3, 'F', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (471, 3, 'F', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (472, 3, 'F', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (473, 3, 'F', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (474, 3, 'F', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (475, 3, 'F', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (476, 3, 'F', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (477, 3, 'F', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (478, 3, 'F', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (479, 3, 'F', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (480, 3, 'F', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (481, 3, 'G', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (482, 3, 'G', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (483, 3, 'G', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (484, 3, 'G', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (485, 3, 'G', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (486, 3, 'G', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (487, 3, 'G', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (488, 3, 'G', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (489, 3, 'G', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (490, 3, 'G', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (491, 3, 'G', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (492, 3, 'G', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (493, 3, 'G', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (494, 3, 'G', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (495, 3, 'G', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (496, 3, 'G', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (497, 3, 'H', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (498, 3, 'H', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (499, 3, 'H', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (500, 3, 'H', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (501, 3, 'H', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (502, 3, 'H', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (503, 3, 'H', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (504, 3, 'H', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (505, 3, 'H', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (506, 3, 'H', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (507, 3, 'H', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (508, 3, 'H', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (509, 3, 'H', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (510, 3, 'H', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (511, 3, 'H', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (512, 3, 'H', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (513, 3, 'I', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (514, 3, 'I', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (515, 3, 'I', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (516, 3, 'I', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (517, 3, 'I', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (518, 3, 'I', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (519, 3, 'I', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (520, 3, 'I', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (521, 3, 'I', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (522, 3, 'I', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (523, 3, 'I', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (524, 3, 'I', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (525, 3, 'I', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (526, 3, 'I', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (527, 3, 'I', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (528, 3, 'I', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (529, 3, 'J', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (530, 3, 'J', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (531, 3, 'J', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (532, 3, 'J', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (533, 3, 'J', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (534, 3, 'J', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (535, 3, 'J', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (536, 3, 'J', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (537, 3, 'J', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (538, 3, 'J', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (539, 3, 'J', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (540, 3, 'J', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (541, 3, 'J', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (542, 3, 'J', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (543, 3, 'J', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (544, 3, 'J', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (545, 3, 'K', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (546, 3, 'K', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (547, 3, 'K', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (548, 3, 'K', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (549, 3, 'K', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (550, 3, 'K', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (551, 3, 'K', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (552, 3, 'K', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (553, 3, 'K', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (554, 3, 'K', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (555, 3, 'K', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (556, 3, 'K', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (557, 3, 'K', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (558, 3, 'K', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (559, 3, 'K', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (560, 3, 'K', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (561, 3, 'L', 1, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (562, 3, 'L', 2, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (563, 3, 'L', 3, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (564, 3, 'L', 4, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (565, 3, 'L', 5, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (566, 3, 'L', 6, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (567, 3, 'L', 7, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (568, 3, 'L', 8, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (569, 3, 'L', 9, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (570, 3, 'L', 10, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (571, 3, 'L', 11, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (572, 3, 'L', 12, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (573, 3, 'L', 13, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (574, 3, 'L', 14, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (575, 3, 'L', 15, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (576, 3, 'L', 16, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (577, 4, 'A', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (578, 4, 'A', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (579, 4, 'A', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (580, 4, 'A', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (581, 4, 'A', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (582, 4, 'A', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (583, 4, 'A', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (584, 4, 'A', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (585, 4, 'A', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (586, 4, 'A', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (587, 4, 'A', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (588, 4, 'A', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (589, 4, 'A', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (590, 4, 'A', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (591, 4, 'A', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (592, 4, 'A', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (593, 4, 'B', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (594, 4, 'B', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (595, 4, 'B', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (596, 4, 'B', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (597, 4, 'B', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (598, 4, 'B', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (599, 4, 'B', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (600, 4, 'B', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (601, 4, 'B', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (602, 4, 'B', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (603, 4, 'B', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (604, 4, 'B', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (605, 4, 'B', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (606, 4, 'B', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (607, 4, 'B', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (608, 4, 'B', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (609, 4, 'C', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (610, 4, 'C', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (611, 4, 'C', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (612, 4, 'C', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (613, 4, 'C', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (614, 4, 'C', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (615, 4, 'C', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (616, 4, 'C', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (617, 4, 'C', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (618, 4, 'C', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (619, 4, 'C', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (620, 4, 'C', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (621, 4, 'C', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (622, 4, 'C', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (623, 4, 'C', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (624, 4, 'C', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (625, 4, 'D', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (626, 4, 'D', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (627, 4, 'D', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (628, 4, 'D', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (629, 4, 'D', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (630, 4, 'D', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (631, 4, 'D', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (632, 4, 'D', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (633, 4, 'D', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (634, 4, 'D', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (635, 4, 'D', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (636, 4, 'D', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (637, 4, 'D', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (638, 4, 'D', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (639, 4, 'D', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (640, 4, 'D', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (641, 4, 'E', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (642, 4, 'E', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (643, 4, 'E', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (644, 4, 'E', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (645, 4, 'E', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (646, 4, 'E', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (647, 4, 'E', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (648, 4, 'E', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (649, 4, 'E', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (650, 4, 'E', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (651, 4, 'E', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (652, 4, 'E', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (653, 4, 'E', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (654, 4, 'E', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (655, 4, 'E', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (656, 4, 'E', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (657, 4, 'F', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (658, 4, 'F', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (659, 4, 'F', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (660, 4, 'F', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (661, 4, 'F', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (662, 4, 'F', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (663, 4, 'F', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (664, 4, 'F', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (665, 4, 'F', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (666, 4, 'F', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (667, 4, 'F', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (668, 4, 'F', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (669, 4, 'F', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (670, 4, 'F', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (671, 4, 'F', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (672, 4, 'F', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (673, 4, 'G', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (674, 4, 'G', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (675, 4, 'G', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (676, 4, 'G', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (677, 4, 'G', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (678, 4, 'G', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (679, 4, 'G', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (680, 4, 'G', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (681, 4, 'G', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (682, 4, 'G', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (683, 4, 'G', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (684, 4, 'G', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (685, 4, 'G', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (686, 4, 'G', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (687, 4, 'G', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (688, 4, 'G', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (689, 4, 'H', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (690, 4, 'H', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (691, 4, 'H', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (692, 4, 'H', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (693, 4, 'H', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (694, 4, 'H', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (695, 4, 'H', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (696, 4, 'H', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (697, 4, 'H', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (698, 4, 'H', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (699, 4, 'H', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (700, 4, 'H', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (701, 4, 'H', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (702, 4, 'H', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (703, 4, 'H', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (704, 4, 'H', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (705, 4, 'I', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (706, 4, 'I', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (707, 4, 'I', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (708, 4, 'I', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (709, 4, 'I', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (710, 4, 'I', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (711, 4, 'I', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (712, 4, 'I', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (713, 4, 'I', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (714, 4, 'I', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (715, 4, 'I', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (716, 4, 'I', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (717, 4, 'I', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (718, 4, 'I', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (719, 4, 'I', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (720, 4, 'I', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (721, 4, 'J', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (722, 4, 'J', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (723, 4, 'J', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (724, 4, 'J', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (725, 4, 'J', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (726, 4, 'J', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (727, 4, 'J', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (728, 4, 'J', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (729, 4, 'J', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (730, 4, 'J', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (731, 4, 'J', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (732, 4, 'J', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (733, 4, 'J', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (734, 4, 'J', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (735, 4, 'J', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (736, 4, 'J', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (737, 4, 'K', 1, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (738, 4, 'K', 2, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (739, 4, 'K', 3, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (740, 4, 'K', 4, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (741, 4, 'K', 5, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (742, 4, 'K', 6, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (743, 4, 'K', 7, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (744, 4, 'K', 8, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (745, 4, 'K', 9, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (746, 4, 'K', 10, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (747, 4, 'K', 11, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (748, 4, 'K', 12, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (749, 4, 'K', 13, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (750, 4, 'K', 14, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (751, 4, 'K', 15, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (752, 4, 'K', 16, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (753, 5, 'A', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (754, 5, 'A', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (755, 5, 'A', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (756, 5, 'A', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (757, 5, 'A', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (758, 5, 'A', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (759, 5, 'A', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (760, 5, 'A', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (761, 5, 'A', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (762, 5, 'A', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (763, 5, 'A', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (764, 5, 'A', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (765, 5, 'A', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (766, 5, 'A', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (767, 5, 'B', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (768, 5, 'B', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (769, 5, 'B', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (770, 5, 'B', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (771, 5, 'B', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (772, 5, 'B', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (773, 5, 'B', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (774, 5, 'B', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (775, 5, 'B', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (776, 5, 'B', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (777, 5, 'B', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (778, 5, 'B', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (779, 5, 'B', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (780, 5, 'B', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (781, 5, 'C', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (782, 5, 'C', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (783, 5, 'C', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (784, 5, 'C', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (785, 5, 'C', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (786, 5, 'C', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (787, 5, 'C', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (788, 5, 'C', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (789, 5, 'C', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (790, 5, 'C', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (791, 5, 'C', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (792, 5, 'C', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (793, 5, 'C', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (794, 5, 'C', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (795, 5, 'D', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (796, 5, 'D', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (797, 5, 'D', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (798, 5, 'D', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (799, 5, 'D', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (800, 5, 'D', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (801, 5, 'D', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (802, 5, 'D', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (803, 5, 'D', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (804, 5, 'D', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (805, 5, 'D', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (806, 5, 'D', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (807, 5, 'D', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (808, 5, 'D', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (809, 5, 'E', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (810, 5, 'E', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (811, 5, 'E', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (812, 5, 'E', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (813, 5, 'E', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (814, 5, 'E', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (815, 5, 'E', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (816, 5, 'E', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (817, 5, 'E', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (818, 5, 'E', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (819, 5, 'E', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (820, 5, 'E', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (821, 5, 'E', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (822, 5, 'E', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (823, 5, 'F', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (824, 5, 'F', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (825, 5, 'F', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (826, 5, 'F', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (827, 5, 'F', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (828, 5, 'F', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (829, 5, 'F', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (830, 5, 'F', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (831, 5, 'F', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (832, 5, 'F', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (833, 5, 'F', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (834, 5, 'F', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (835, 5, 'F', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (836, 5, 'F', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (837, 5, 'G', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (838, 5, 'G', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (839, 5, 'G', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (840, 5, 'G', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (841, 5, 'G', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (842, 5, 'G', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (843, 5, 'G', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (844, 5, 'G', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (845, 5, 'G', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (846, 5, 'G', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (847, 5, 'G', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (848, 5, 'G', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (849, 5, 'G', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (850, 5, 'G', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (851, 5, 'H', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (852, 5, 'H', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (853, 5, 'H', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (854, 5, 'H', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (855, 5, 'H', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (856, 5, 'H', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (857, 5, 'H', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (858, 5, 'H', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (859, 5, 'H', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (860, 5, 'H', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (861, 5, 'H', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (862, 5, 'H', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (863, 5, 'H', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (864, 5, 'H', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (865, 5, 'I', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (866, 5, 'I', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (867, 5, 'I', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (868, 5, 'I', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (869, 5, 'I', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (870, 5, 'I', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (871, 5, 'I', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (872, 5, 'I', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (873, 5, 'I', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (874, 5, 'I', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (875, 5, 'I', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (876, 5, 'I', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (877, 5, 'I', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (878, 5, 'I', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (879, 5, 'J', 1, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (880, 5, 'J', 2, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (881, 5, 'J', 3, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (882, 5, 'J', 4, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (883, 5, 'J', 5, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (884, 5, 'J', 6, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (885, 5, 'J', 7, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (886, 5, 'J', 8, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (887, 5, 'J', 9, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (888, 5, 'J', 10, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (889, 5, 'J', 11, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (890, 5, 'J', 12, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (891, 5, 'J', 13, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (892, 5, 'J', 14, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (893, 6, 'A', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (894, 6, 'A', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (895, 6, 'A', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (896, 6, 'A', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (897, 6, 'A', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (898, 6, 'A', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (899, 6, 'A', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (900, 6, 'A', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (901, 6, 'A', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (902, 6, 'A', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (903, 6, 'A', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (904, 6, 'A', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (905, 6, 'A', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (906, 6, 'A', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (907, 6, 'B', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (908, 6, 'B', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (909, 6, 'B', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (910, 6, 'B', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (911, 6, 'B', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (912, 6, 'B', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (913, 6, 'B', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (914, 6, 'B', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (915, 6, 'B', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (916, 6, 'B', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (917, 6, 'B', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (918, 6, 'B', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (919, 6, 'B', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (920, 6, 'B', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (921, 6, 'C', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (922, 6, 'C', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (923, 6, 'C', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (924, 6, 'C', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (925, 6, 'C', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (926, 6, 'C', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (927, 6, 'C', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (928, 6, 'C', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (929, 6, 'C', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (930, 6, 'C', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (931, 6, 'C', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (932, 6, 'C', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (933, 6, 'C', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (934, 6, 'C', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (935, 6, 'D', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (936, 6, 'D', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (937, 6, 'D', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (938, 6, 'D', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (939, 6, 'D', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (940, 6, 'D', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (941, 6, 'D', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (942, 6, 'D', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (943, 6, 'D', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (944, 6, 'D', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (945, 6, 'D', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (946, 6, 'D', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (947, 6, 'D', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (948, 6, 'D', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (949, 6, 'E', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (950, 6, 'E', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (951, 6, 'E', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (952, 6, 'E', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (953, 6, 'E', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (954, 6, 'E', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (955, 6, 'E', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (956, 6, 'E', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (957, 6, 'E', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (958, 6, 'E', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (959, 6, 'E', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (960, 6, 'E', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (961, 6, 'E', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (962, 6, 'E', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (963, 6, 'F', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (964, 6, 'F', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (965, 6, 'F', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (966, 6, 'F', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (967, 6, 'F', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (968, 6, 'F', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (969, 6, 'F', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (970, 6, 'F', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (971, 6, 'F', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (972, 6, 'F', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (973, 6, 'F', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (974, 6, 'F', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (975, 6, 'F', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (976, 6, 'F', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (977, 6, 'G', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (978, 6, 'G', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (979, 6, 'G', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (980, 6, 'G', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (981, 6, 'G', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (982, 6, 'G', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (983, 6, 'G', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (984, 6, 'G', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (985, 6, 'G', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (986, 6, 'G', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (987, 6, 'G', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (988, 6, 'G', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (989, 6, 'G', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (990, 6, 'G', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (991, 6, 'H', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (992, 6, 'H', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (993, 6, 'H', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (994, 6, 'H', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (995, 6, 'H', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (996, 6, 'H', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (997, 6, 'H', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (998, 6, 'H', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (999, 6, 'H', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1000, 6, 'H', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1001, 6, 'H', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1002, 6, 'H', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1003, 6, 'H', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1004, 6, 'H', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1005, 6, 'I', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1006, 6, 'I', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1007, 6, 'I', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1008, 6, 'I', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1009, 6, 'I', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1010, 6, 'I', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1011, 6, 'I', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1012, 6, 'I', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1013, 6, 'I', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1014, 6, 'I', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1015, 6, 'I', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1016, 6, 'I', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1017, 6, 'I', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1018, 6, 'I', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1019, 6, 'J', 1, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1020, 6, 'J', 2, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1021, 6, 'J', 3, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1022, 6, 'J', 4, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1023, 6, 'J', 5, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1024, 6, 'J', 6, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1025, 6, 'J', 7, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1026, 6, 'J', 8, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1027, 6, 'J', 9, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1028, 6, 'J', 10, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1029, 6, 'J', 11, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1030, 6, 'J', 12, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1031, 6, 'J', 13, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1032, 6, 'J', 14, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1033, 7, 'A', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1034, 7, 'A', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1035, 7, 'A', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1036, 7, 'A', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1037, 7, 'A', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1038, 7, 'A', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1039, 7, 'A', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1040, 7, 'A', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1041, 7, 'A', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1042, 7, 'A', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1043, 7, 'A', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1044, 7, 'A', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1045, 7, 'A', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1046, 7, 'A', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1047, 7, 'B', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1048, 7, 'B', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1049, 7, 'B', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1050, 7, 'B', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1051, 7, 'B', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1052, 7, 'B', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1053, 7, 'B', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1054, 7, 'B', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1055, 7, 'B', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1056, 7, 'B', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1057, 7, 'B', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1058, 7, 'B', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1059, 7, 'B', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1060, 7, 'B', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1061, 7, 'C', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1062, 7, 'C', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1063, 7, 'C', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1064, 7, 'C', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1065, 7, 'C', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1066, 7, 'C', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1067, 7, 'C', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1068, 7, 'C', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1069, 7, 'C', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1070, 7, 'C', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1071, 7, 'C', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1072, 7, 'C', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1073, 7, 'C', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1074, 7, 'C', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1075, 7, 'D', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1076, 7, 'D', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1077, 7, 'D', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1078, 7, 'D', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1079, 7, 'D', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1080, 7, 'D', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1081, 7, 'D', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1082, 7, 'D', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1083, 7, 'D', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1084, 7, 'D', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1085, 7, 'D', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1086, 7, 'D', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1087, 7, 'D', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1088, 7, 'D', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1089, 7, 'E', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1090, 7, 'E', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1091, 7, 'E', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1092, 7, 'E', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1093, 7, 'E', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1094, 7, 'E', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1095, 7, 'E', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1096, 7, 'E', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1097, 7, 'E', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1098, 7, 'E', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1099, 7, 'E', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1100, 7, 'E', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1101, 7, 'E', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1102, 7, 'E', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1103, 7, 'F', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1104, 7, 'F', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1105, 7, 'F', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1106, 7, 'F', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1107, 7, 'F', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1108, 7, 'F', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1109, 7, 'F', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1110, 7, 'F', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1111, 7, 'F', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1112, 7, 'F', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1113, 7, 'F', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1114, 7, 'F', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1115, 7, 'F', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1116, 7, 'F', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1117, 7, 'G', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1118, 7, 'G', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1119, 7, 'G', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1120, 7, 'G', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1121, 7, 'G', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1122, 7, 'G', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1123, 7, 'G', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1124, 7, 'G', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1125, 7, 'G', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1126, 7, 'G', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1127, 7, 'G', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1128, 7, 'G', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1129, 7, 'G', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1130, 7, 'G', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1131, 7, 'H', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1132, 7, 'H', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1133, 7, 'H', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1134, 7, 'H', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1135, 7, 'H', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1136, 7, 'H', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1137, 7, 'H', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1138, 7, 'H', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1139, 7, 'H', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1140, 7, 'H', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1141, 7, 'H', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1142, 7, 'H', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1143, 7, 'H', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1144, 7, 'H', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1145, 7, 'I', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1146, 7, 'I', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1147, 7, 'I', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1148, 7, 'I', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1149, 7, 'I', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1150, 7, 'I', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1151, 7, 'I', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1152, 7, 'I', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1153, 7, 'I', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1154, 7, 'I', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1155, 7, 'I', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1156, 7, 'I', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1157, 7, 'I', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1158, 7, 'I', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1159, 7, 'J', 1, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1160, 7, 'J', 2, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1161, 7, 'J', 3, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1162, 7, 'J', 4, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1163, 7, 'J', 5, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1164, 7, 'J', 6, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1165, 7, 'J', 7, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1166, 7, 'J', 8, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1167, 7, 'J', 9, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1168, 7, 'J', 10, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1169, 7, 'J', 11, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1170, 7, 'J', 12, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1171, 7, 'J', 13, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1172, 7, 'J', 14, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1173, 8, 'A', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1174, 8, 'A', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1175, 8, 'A', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1176, 8, 'A', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1177, 8, 'A', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1178, 8, 'A', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1179, 8, 'A', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1180, 8, 'A', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1181, 8, 'A', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1182, 8, 'A', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1183, 8, 'A', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1184, 8, 'A', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1185, 8, 'A', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1186, 8, 'A', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1187, 8, 'A', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1188, 8, 'A', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1189, 8, 'A', 17, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1190, 8, 'A', 18, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1191, 8, 'A', 19, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1192, 8, 'A', 20, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1193, 8, 'A', 21, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1194, 8, 'A', 22, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1195, 8, 'A', 23, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1196, 8, 'A', 24, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1197, 8, 'A', 25, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1198, 8, 'B', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1199, 8, 'B', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1200, 8, 'B', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1201, 8, 'B', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1202, 8, 'B', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1203, 8, 'B', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1204, 8, 'B', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1205, 8, 'B', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1206, 8, 'B', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1207, 8, 'B', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1208, 8, 'B', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1209, 8, 'B', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1210, 8, 'B', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1211, 8, 'B', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1212, 8, 'B', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1213, 8, 'B', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1214, 8, 'B', 17, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1215, 8, 'B', 18, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1216, 8, 'B', 19, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1217, 8, 'B', 20, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1218, 8, 'B', 21, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1219, 8, 'B', 22, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1220, 8, 'B', 23, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1221, 8, 'B', 24, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1222, 8, 'B', 25, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1223, 8, 'C', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1224, 8, 'C', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1225, 8, 'C', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1226, 8, 'C', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1227, 8, 'C', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1228, 8, 'C', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1229, 8, 'C', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1230, 8, 'C', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1231, 8, 'C', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1232, 8, 'C', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1233, 8, 'C', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1234, 8, 'C', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1235, 8, 'C', 13, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1236, 8, 'C', 14, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1237, 8, 'C', 15, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1238, 8, 'C', 16, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1239, 8, 'C', 17, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1240, 8, 'C', 18, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1241, 8, 'C', 19, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1242, 8, 'C', 20, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1243, 8, 'C', 21, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1244, 8, 'C', 22, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1245, 8, 'C', 23, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1246, 8, 'C', 24, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1247, 8, 'C', 25, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1248, 8, 'D', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1249, 8, 'D', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1250, 8, 'D', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1251, 8, 'D', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1252, 8, 'D', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1253, 8, 'D', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1254, 8, 'D', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1255, 8, 'D', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1256, 8, 'D', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1257, 8, 'D', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1258, 8, 'D', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1259, 8, 'D', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1260, 8, 'D', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1261, 8, 'D', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1262, 8, 'D', 15, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1263, 8, 'D', 16, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1264, 8, 'D', 17, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1265, 8, 'D', 18, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1266, 8, 'D', 19, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1267, 8, 'D', 20, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1268, 8, 'D', 21, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1269, 8, 'D', 22, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1270, 8, 'D', 23, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1271, 8, 'D', 24, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1272, 8, 'D', 25, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1273, 8, 'E', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1274, 8, 'E', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1275, 8, 'E', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1276, 8, 'E', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1277, 8, 'E', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1278, 8, 'E', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1279, 8, 'E', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1280, 8, 'E', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1281, 8, 'E', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1282, 8, 'E', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1283, 8, 'E', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1284, 8, 'E', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1285, 8, 'E', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1286, 8, 'E', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1287, 8, 'E', 15, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1288, 8, 'E', 16, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1289, 8, 'E', 17, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1290, 8, 'E', 18, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1291, 8, 'E', 19, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1292, 8, 'E', 20, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1293, 8, 'E', 21, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1294, 8, 'E', 22, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1295, 8, 'E', 23, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1296, 8, 'E', 24, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1297, 8, 'E', 25, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1298, 8, 'F', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1299, 8, 'F', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1300, 8, 'F', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1301, 8, 'F', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1302, 8, 'F', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1303, 8, 'F', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1304, 8, 'F', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1305, 8, 'F', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1306, 8, 'F', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1307, 8, 'F', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1308, 8, 'F', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1309, 8, 'F', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1310, 8, 'F', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1311, 8, 'F', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1312, 8, 'F', 15, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1313, 8, 'F', 16, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1314, 8, 'F', 17, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1315, 8, 'F', 18, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1316, 8, 'F', 19, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1317, 8, 'F', 20, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1318, 8, 'F', 21, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1319, 8, 'F', 22, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1320, 8, 'F', 23, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1321, 8, 'F', 24, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1322, 8, 'F', 25, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1323, 8, 'G', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1324, 8, 'G', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1325, 8, 'G', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1326, 8, 'G', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1327, 8, 'G', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1328, 8, 'G', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1329, 8, 'G', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1330, 8, 'G', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1331, 8, 'G', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1332, 8, 'G', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1333, 8, 'G', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1334, 8, 'G', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1335, 8, 'G', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1336, 8, 'G', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1337, 8, 'G', 15, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1338, 8, 'G', 16, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1339, 8, 'G', 17, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1340, 8, 'G', 18, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1341, 8, 'G', 19, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1342, 8, 'G', 20, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1343, 8, 'G', 21, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1344, 8, 'G', 22, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1345, 8, 'G', 23, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1346, 8, 'G', 24, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1347, 8, 'G', 25, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1348, 8, 'H', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1349, 8, 'H', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1350, 8, 'H', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1351, 8, 'H', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1352, 8, 'H', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1353, 8, 'H', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1354, 8, 'H', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1355, 8, 'H', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1356, 8, 'H', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1357, 8, 'H', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1358, 8, 'H', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1359, 8, 'H', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1360, 8, 'H', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1361, 8, 'H', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1362, 8, 'H', 15, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1363, 8, 'H', 16, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1364, 8, 'H', 17, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1365, 8, 'H', 18, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1366, 8, 'H', 19, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1367, 8, 'H', 20, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1368, 8, 'H', 21, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1369, 8, 'H', 22, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1370, 8, 'H', 23, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1371, 8, 'H', 24, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1372, 8, 'H', 25, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1373, 8, 'I', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1374, 8, 'I', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1375, 8, 'I', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1376, 8, 'I', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1377, 8, 'I', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1378, 8, 'I', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1379, 8, 'I', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1380, 8, 'I', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1381, 8, 'I', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1382, 8, 'I', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1383, 8, 'I', 11, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1384, 8, 'I', 12, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1385, 8, 'I', 13, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1386, 8, 'I', 14, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1387, 8, 'I', 15, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1388, 8, 'I', 16, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1389, 8, 'I', 17, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1390, 8, 'I', 18, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1391, 8, 'I', 19, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1392, 8, 'I', 20, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1393, 8, 'I', 21, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1394, 8, 'I', 22, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1395, 8, 'I', 23, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1396, 8, 'I', 24, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1397, 8, 'I', 25, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1398, 8, 'J', 1, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1399, 8, 'J', 2, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1400, 8, 'J', 3, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1401, 8, 'J', 4, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1402, 8, 'J', 5, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1403, 8, 'J', 6, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1404, 8, 'J', 7, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1405, 8, 'J', 8, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1406, 8, 'J', 9, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1407, 8, 'J', 10, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1408, 8, 'J', 11, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1409, 8, 'J', 12, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1410, 8, 'J', 13, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1411, 8, 'J', 14, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1412, 8, 'J', 15, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1413, 8, 'J', 16, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1414, 8, 'J', 17, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1415, 8, 'J', 18, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1416, 8, 'J', 19, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1417, 8, 'J', 20, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1418, 8, 'J', 21, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1419, 8, 'J', 22, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1420, 8, 'J', 23, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1421, 8, 'J', 24, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1422, 8, 'J', 25, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1423, 9, 'A', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1424, 9, 'A', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1425, 9, 'A', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1426, 9, 'A', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1427, 9, 'A', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1428, 9, 'A', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1429, 9, 'A', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1430, 9, 'A', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1431, 9, 'A', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1432, 9, 'A', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1433, 9, 'A', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1434, 9, 'A', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1435, 9, 'B', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1436, 9, 'B', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1437, 9, 'B', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1438, 9, 'B', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1439, 9, 'B', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1440, 9, 'B', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1441, 9, 'B', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1442, 9, 'B', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1443, 9, 'B', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1444, 9, 'B', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1445, 9, 'B', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1446, 9, 'B', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1447, 9, 'C', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1448, 9, 'C', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1449, 9, 'C', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1450, 9, 'C', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1451, 9, 'C', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1452, 9, 'C', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1453, 9, 'C', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1454, 9, 'C', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1455, 9, 'C', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1456, 9, 'C', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1457, 9, 'C', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1458, 9, 'C', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1459, 9, 'D', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1460, 9, 'D', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1461, 9, 'D', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1462, 9, 'D', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1463, 9, 'D', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1464, 9, 'D', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1465, 9, 'D', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1466, 9, 'D', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1467, 9, 'D', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1468, 9, 'D', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1469, 9, 'D', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1470, 9, 'D', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1471, 9, 'E', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1472, 9, 'E', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1473, 9, 'E', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1474, 9, 'E', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1475, 9, 'E', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1476, 9, 'E', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1477, 9, 'E', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1478, 9, 'E', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1479, 9, 'E', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1480, 9, 'E', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1481, 9, 'E', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1482, 9, 'E', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1483, 9, 'F', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1484, 9, 'F', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1485, 9, 'F', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1486, 9, 'F', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1487, 9, 'F', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1488, 9, 'F', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1489, 9, 'F', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1490, 9, 'F', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1491, 9, 'F', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1492, 9, 'F', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1493, 9, 'F', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1494, 9, 'F', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1495, 9, 'G', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1496, 9, 'G', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1497, 9, 'G', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1498, 9, 'G', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1499, 9, 'G', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1500, 9, 'G', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1501, 9, 'G', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1502, 9, 'G', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1503, 9, 'G', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1504, 9, 'G', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1505, 9, 'G', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1506, 9, 'G', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1507, 9, 'H', 1, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1508, 9, 'H', 2, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1509, 9, 'H', 3, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1510, 9, 'H', 4, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1511, 9, 'H', 5, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1512, 9, 'H', 6, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1513, 9, 'H', 7, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1514, 9, 'H', 8, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1515, 9, 'H', 9, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1516, 9, 'H', 10, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1517, 9, 'H', 11, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1518, 9, 'H', 12, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1519, 10, 'A', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1520, 10, 'A', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1521, 10, 'A', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1522, 10, 'A', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1523, 10, 'A', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1524, 10, 'A', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1525, 10, 'A', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1526, 10, 'A', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1527, 10, 'A', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1528, 10, 'A', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1529, 10, 'A', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1530, 10, 'A', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1531, 10, 'B', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1532, 10, 'B', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1533, 10, 'B', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1534, 10, 'B', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1535, 10, 'B', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1536, 10, 'B', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1537, 10, 'B', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1538, 10, 'B', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1539, 10, 'B', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1540, 10, 'B', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1541, 10, 'B', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1542, 10, 'B', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1543, 10, 'C', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1544, 10, 'C', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1545, 10, 'C', 3, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1546, 10, 'C', 4, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1547, 10, 'C', 5, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1548, 10, 'C', 6, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1549, 10, 'C', 7, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1550, 10, 'C', 8, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1551, 10, 'C', 9, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1552, 10, 'C', 10, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1553, 10, 'C', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1554, 10, 'C', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1555, 10, 'D', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1556, 10, 'D', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1557, 10, 'D', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1558, 10, 'D', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1559, 10, 'D', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1560, 10, 'D', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1561, 10, 'D', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1562, 10, 'D', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1563, 10, 'D', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1564, 10, 'D', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1565, 10, 'D', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1566, 10, 'D', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1567, 10, 'E', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1568, 10, 'E', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1569, 10, 'E', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1570, 10, 'E', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1571, 10, 'E', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1572, 10, 'E', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1573, 10, 'E', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1574, 10, 'E', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1575, 10, 'E', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1576, 10, 'E', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1577, 10, 'E', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1578, 10, 'E', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1579, 10, 'F', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1580, 10, 'F', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1581, 10, 'F', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1582, 10, 'F', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1583, 10, 'F', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1584, 10, 'F', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1585, 10, 'F', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1586, 10, 'F', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1587, 10, 'F', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1588, 10, 'F', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1589, 10, 'F', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1590, 10, 'F', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1591, 10, 'G', 1, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1592, 10, 'G', 2, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1593, 10, 'G', 3, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1594, 10, 'G', 4, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1595, 10, 'G', 5, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1596, 10, 'G', 6, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1597, 10, 'G', 7, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1598, 10, 'G', 8, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1599, 10, 'G', 9, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1600, 10, 'G', 10, 'VIP', 15000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1601, 10, 'G', 11, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1602, 10, 'G', 12, 'STANDARD', 0.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1603, 10, 'H', 1, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1604, 10, 'H', 2, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1605, 10, 'H', 3, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1606, 10, 'H', 4, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1607, 10, 'H', 5, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1608, 10, 'H', 6, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1609, 10, 'H', 7, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1610, 10, 'H', 8, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1611, 10, 'H', 9, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1612, 10, 'H', 10, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1613, 10, 'H', 11, 'COUPLE', 30000.00);
INSERT INTO Seats (seat_id, room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (1614, 10, 'H', 12, 'COUPLE', 30000.00);
SET IDENTITY_INSERT Seats OFF;
GO

SET IDENTITY_INSERT Combos ON;
INSERT INTO Combos (combo_id, combo_code, combo_name, combo_name_en, description, description_en, price, image_url, badge_text, status) VALUES
(1, 'SVC_MY_COMBO',     N'SVC My Combo',              N'SVC My Combo',              N'1 Bắp lớn vị tự chọn + 1 Nước ngọt lớn',                     N'1 Large Popcorn + 1 Large Soft Drink',                   95000.00,  'https://images.unsplash.com/photo-1585647347483-22b66260dfff?auto=format&fit=crop&w=500&q=80', N'FREE CARAMEL', 1),
(2, 'SVC_COUPLE_COMBO', N'SVC Couple Combo',          N'SVC Couple Combo',          N'1 Bắp lớn vị tự chọn + 2 Nước ngọt lớn',                     N'1 Large Popcorn + 2 Large Soft Drinks',                 125000.00,  'https://images.unsplash.com/photo-1578849278619-e73505e9610f?auto=format&fit=crop&w=500&q=80', N'BEST SELLER',  1),
(3, 'SVC_BUCKET_COMBO', N'SVC Starlight Bucket Combo',N'SVC Starlight Bucket Combo',N'1 Xô bắp phiên bản đặc biệt + 2 Nước ngọt lớn',              N'1 Special Edition Popcorn Bucket + 2 Large Soft Drinks',219000.00,  'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=500&q=80', N'LIMITED',      1),
(4, 'SVC_ONLINE_159K',  N'SVC Online Combo 159K',     N'SVC Online Combo 159K',     N'2 Bắp lớn vị tự chọn + 2 Nước ngọt lớn (Ưu đãi Online)',    N'2 Large Popcorns + 2 Large Soft Drinks (Online Deal)',  159000.00,  'https://images.unsplash.com/photo-1505686994434-e3cc5abf1330?auto=format&fit=crop&w=500&q=80', N'ONLINE DEAL',  1),
(5, 'SVC_POPCORN_L',    N'Bắp Phô Mai / Caramel (L)', N'Cheese / Caramel Popcorn (L)',N'1 Bắp rang bơ vị Phô mai hoặc Caramel cỡ lớn',             N'1 Large Cheese or Caramel Popcorn',                      45000.00,  'https://images.unsplash.com/photo-1572177191856-3cde618dee1f?auto=format&fit=crop&w=500&q=80', NULL,            1),
(6, 'SVC_DRINK_L',      N'Nước Ngọt Tươi (L)',        N'Large Soft Drink (L)',      N'Coca-Cola / Sprite / Fanta cỡ lớn mát lạnh',                 N'Chilled Large Coca-Cola / Sprite / Fanta',               15000.00,  'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?auto=format&fit=crop&w=500&q=80', NULL,            1);
SET IDENTITY_INSERT Combos OFF;
GO

-- ================================================================
-- SEED DATA: Showtimes (Dec 15 - Dec 24, 2026)
-- ================================================================
-- Clean NOW_SHOWING Showtimes (Dec 16 - Dec 24, 2026; 4 days/movie, 3-4 slots/day, 0 overlaps)

INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 5, '2026-12-16', '09:00:00', '11:22:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 5, '2026-12-16', '11:50:00', '14:12:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 8, '2026-12-16', '15:25:00', '17:47:00', 130000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 8, '2026-12-19', '11:55:00', '14:17:00', 130000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 7, '2026-12-19', '15:15:00', '17:37:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 6, '2026-12-19', '18:50:00', '21:12:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 6, '2026-12-21', '15:20:00', '17:42:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 5, '2026-12-21', '18:55:00', '21:17:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 5, '2026-12-21', '22:05:00', '23:59:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 5, '2026-12-24', '18:45:00', '21:07:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 5, '2026-12-24', '22:10:00', '23:59:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (1, 5, '2026-12-24', '10:25:00', '12:47:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 6, '2026-12-16', '11:50:00', '13:54:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 5, '2026-12-16', '15:25:00', '17:29:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 7, '2026-12-16', '18:45:00', '20:49:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 6, '2026-12-16', '22:10:00', '23:59:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 5, '2026-12-19', '15:15:00', '17:19:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 7, '2026-12-19', '18:50:00', '20:54:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 5, '2026-12-19', '22:15:00', '23:59:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 5, '2026-12-19', '10:15:00', '12:19:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 6, '2026-12-21', '18:55:00', '20:59:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 6, '2026-12-21', '22:05:00', '23:59:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 5, '2026-12-21', '10:20:00', '12:24:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 5, '2026-12-21', '13:40:00', '15:44:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 6, '2026-12-24', '22:10:00', '23:59:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 6, '2026-12-24', '10:25:00', '12:29:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 5, '2026-12-24', '13:30:00', '15:34:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (2, 6, '2026-12-24', '17:05:00', '19:09:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 1, '2026-12-16', '15:25:00', '17:23:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 1, '2026-12-16', '18:45:00', '20:43:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 1, '2026-12-16', '22:10:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 1, '2026-12-19', '18:50:00', '20:48:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 1, '2026-12-19', '22:15:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 4, '2026-12-19', '10:15:00', '12:13:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 4, '2026-12-21', '22:05:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 3, '2026-12-21', '10:20:00', '12:18:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 2, '2026-12-21', '13:40:00', '15:38:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 2, '2026-12-24', '10:25:00', '12:23:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 1, '2026-12-24', '13:30:00', '15:28:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (3, 1, '2026-12-24', '17:05:00', '19:03:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 5, '2026-12-16', '18:45:00', '20:27:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 7, '2026-12-16', '22:10:00', '23:52:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 7, '2026-12-16', '10:25:00', '12:07:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 7, '2026-12-16', '13:30:00', '15:12:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 6, '2026-12-19', '22:15:00', '23:57:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 6, '2026-12-19', '10:15:00', '11:57:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 6, '2026-12-19', '13:35:00', '15:17:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 2, '2026-12-19', '17:10:00', '18:52:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 6, '2026-12-21', '10:20:00', '12:02:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 7, '2026-12-21', '13:40:00', '15:22:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 5, '2026-12-21', '17:00:00', '18:42:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 7, '2026-12-21', '20:20:00', '22:02:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 6, '2026-12-24', '13:30:00', '15:12:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 7, '2026-12-24', '17:05:00', '18:47:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 6, '2026-12-24', '20:25:00', '22:07:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (4, 7, '2026-12-24', '09:00:00', '10:42:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 9, '2026-12-16', '22:10:00', '23:59:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 9, '2026-12-16', '10:25:00', '12:20:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 9, '2026-12-16', '13:30:00', '15:25:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 9, '2026-12-19', '10:15:00', '12:10:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 9, '2026-12-19', '13:35:00', '15:30:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 9, '2026-12-19', '17:10:00', '19:05:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 9, '2026-12-21', '13:40:00', '15:35:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 9, '2026-12-21', '17:00:00', '18:55:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 10, '2026-12-21', '20:20:00', '22:15:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 10, '2026-12-24', '17:05:00', '19:00:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 9, '2026-12-24', '20:25:00', '22:20:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (5, 9, '2026-12-24', '09:00:00', '10:55:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 1, '2026-12-16', '10:25:00', '12:10:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 4, '2026-12-16', '13:30:00', '15:15:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 6, '2026-12-16', '17:05:00', '18:50:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 6, '2026-12-16', '20:25:00', '22:10:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 3, '2026-12-19', '13:35:00', '15:20:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 3, '2026-12-19', '17:10:00', '18:55:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 5, '2026-12-19', '20:15:00', '22:00:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 7, '2026-12-19', '09:05:00', '10:50:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 7, '2026-12-21', '17:00:00', '18:45:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 1, '2026-12-21', '20:20:00', '22:05:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 7, '2026-12-21', '09:10:00', '10:55:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 7, '2026-12-21', '11:45:00', '13:30:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 7, '2026-12-24', '20:25:00', '22:10:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 1, '2026-12-24', '09:00:00', '10:45:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 7, '2026-12-24', '11:50:00', '13:35:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (11, 2, '2026-12-24', '15:25:00', '17:10:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 1, '2026-12-16', '13:30:00', '15:08:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 3, '2026-12-16', '17:05:00', '18:43:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 2, '2026-12-16', '20:25:00', '22:03:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 4, '2026-12-19', '17:10:00', '18:48:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 2, '2026-12-19', '20:15:00', '21:53:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 1, '2026-12-19', '09:05:00', '10:43:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 2, '2026-12-21', '20:20:00', '21:58:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 1, '2026-12-21', '09:10:00', '10:48:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 1, '2026-12-21', '11:45:00', '13:23:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 3, '2026-12-24', '09:00:00', '10:38:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 1, '2026-12-24', '11:50:00', '13:28:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (12, 3, '2026-12-24', '15:25:00', '17:03:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 4, '2026-12-16', '17:05:00', '18:47:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 3, '2026-12-16', '20:25:00', '22:07:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 6, '2026-12-16', '09:00:00', '10:42:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 2, '2026-12-16', '11:50:00', '13:32:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 3, '2026-12-19', '20:15:00', '21:57:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 2, '2026-12-19', '09:05:00', '10:47:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 7, '2026-12-19', '11:55:00', '13:37:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 1, '2026-12-19', '15:15:00', '16:57:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 2, '2026-12-21', '09:10:00', '10:52:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 2, '2026-12-21', '11:45:00', '13:27:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 1, '2026-12-21', '15:20:00', '17:02:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 3, '2026-12-21', '18:55:00', '20:37:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 3, '2026-12-24', '11:50:00', '13:32:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 4, '2026-12-24', '15:25:00', '17:07:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 2, '2026-12-24', '18:45:00', '20:27:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (13, 7, '2026-12-24', '22:10:00', '23:52:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 8, '2026-12-16', '20:25:00', '22:31:00', 130000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 8, '2026-12-16', '09:00:00', '11:06:00', 130000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 10, '2026-12-16', '11:50:00', '13:56:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 10, '2026-12-19', '09:05:00', '11:11:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 10, '2026-12-19', '11:55:00', '14:01:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 8, '2026-12-19', '15:15:00', '17:21:00', 130000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 8, '2026-12-21', '11:45:00', '13:51:00', 130000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 8, '2026-12-21', '15:20:00', '17:26:00', 130000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 8, '2026-12-21', '18:55:00', '21:01:00', 130000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 8, '2026-12-24', '15:25:00', '17:31:00', 130000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 8, '2026-12-24', '18:45:00', '20:51:00', 130000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (14, 8, '2026-12-24', '22:10:00', '23:59:00', 130000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 2, '2026-12-16', '09:00:00', '10:54:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 3, '2026-12-16', '11:50:00', '13:44:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 2, '2026-12-16', '15:25:00', '17:19:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 2, '2026-12-16', '22:10:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 1, '2026-12-19', '11:55:00', '13:49:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 2, '2026-12-19', '15:15:00', '17:09:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 4, '2026-12-19', '18:50:00', '20:44:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 2, '2026-12-19', '22:15:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 3, '2026-12-21', '15:20:00', '17:14:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 4, '2026-12-21', '18:55:00', '20:49:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 1, '2026-12-21', '22:05:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 4, '2026-12-21', '10:20:00', '12:14:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 3, '2026-12-24', '18:45:00', '20:39:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 4, '2026-12-24', '22:10:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 4, '2026-12-24', '10:25:00', '12:19:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (15, 2, '2026-12-24', '13:30:00', '15:24:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (16, 7, '2026-12-16', '15:25:00', '17:33:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (16, 5, '2026-12-16', '22:10:00', '23:59:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (16, 4, '2026-12-16', '10:25:00', '12:33:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (16, 7, '2026-12-19', '22:15:00', '23:59:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (16, 3, '2026-12-19', '10:15:00', '12:23:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (16, 4, '2026-12-19', '13:35:00', '15:43:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (16, 7, '2026-12-21', '22:05:00', '23:59:00', 115000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (16, 4, '2026-12-21', '13:40:00', '15:48:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (16, 2, '2026-12-21', '17:00:00', '19:08:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (16, 1, '2026-12-24', '22:10:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (16, 4, '2026-12-24', '18:45:00', '20:53:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (17, 3, '2026-12-16', '22:10:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (17, 4, '2026-12-16', '20:25:00', '22:26:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (17, 3, '2026-12-16', '09:00:00', '11:01:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (17, 3, '2026-12-19', '22:15:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (17, 2, '2026-12-19', '11:55:00', '13:56:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (17, 2, '2026-12-21', '22:05:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (17, 2, '2026-12-24', '22:10:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 9, '2026-12-16', '18:45:00', '20:37:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 10, '2026-12-16', '22:10:00', '23:59:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 10, '2026-12-16', '17:05:00', '18:57:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 9, '2026-12-19', '22:15:00', '23:59:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 10, '2026-12-19', '17:10:00', '19:02:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 9, '2026-12-19', '20:15:00', '22:07:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 9, '2026-12-21', '10:20:00', '12:12:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 10, '2026-12-21', '13:40:00', '15:32:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 10, '2026-12-21', '17:00:00', '18:52:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 9, '2026-12-24', '13:30:00', '15:22:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 9, '2026-12-24', '17:05:00', '18:57:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (18, 10, '2026-12-24', '20:25:00', '22:17:00', 145000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (19, 4, '2026-12-19', '22:15:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (19, 4, '2026-12-21', '17:00:00', '18:49:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (19, 3, '2026-12-21', '22:05:00', '23:54:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (19, 3, '2026-12-24', '22:10:00', '23:59:00', 90000.00, 'OPEN');
INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES (19, 4, '2026-12-24', '13:30:00', '15:19:00', 90000.00, 'OPEN');
GO

-- Extra Room 1 Showtimes (Dec 15 - Dec 22, 2026) for Check-in & Review Seed Bookings
SET IDENTITY_INSERT Showtimes ON;
INSERT INTO Showtimes (showtime_id, movie_id, room_id, show_date, start_time, end_time, base_price, status) VALUES
(201, 1,  1, '2026-12-15', '08:00:00', '10:22:00', 115000.00, 'OPEN'),
(202, 2,  1, '2026-12-15', '10:35:00', '12:39:00', 115000.00, 'OPEN'),
(203, 3,  1, '2026-12-15', '12:55:00', '14:53:00', 115000.00, 'OPEN'),
(204, 4,  1, '2026-12-15', '15:10:00', '16:55:00', 115000.00, 'OPEN'),
(205, 5,  1, '2026-12-15', '17:10:00', '19:05:00', 115000.00, 'OPEN'),
(206, 11, 1, '2026-12-15', '19:20:00', '21:05:00', 115000.00, 'OPEN'),
(207, 12, 1, '2026-12-15', '21:20:00', '22:58:00', 115000.00, 'OPEN'),
(208, 13, 1, '2026-12-16', '08:15:00', '09:57:00', 115000.00, 'OPEN'),
(209, 1,  1, '2026-12-17', '19:00:00', '21:22:00', 115000.00, 'OPEN'),
(210, 2,  1, '2026-12-18', '19:30:00', '21:34:00', 115000.00, 'OPEN'),
(211, 3,  1, '2026-12-20', '18:30:00', '20:28:00', 115000.00, 'OPEN'),
(212, 14, 1, '2026-12-22', '20:00:00', '22:06:00', 115000.00, 'OPEN');
SET IDENTITY_INSERT Showtimes OFF;
GO

-- ================================================================
-- SAMPLE SEED DATA: Bookings & Tickets
-- 10 Customers (user_id 3..12): 4-5 PAID tickets each (3-4 checked_in=1 Dec 15-16 + 1 checked_in=0 Dec 17-22)
-- 5 Other Customers (user_id 15..19): 1 PAID ticket each with checked_in=0 (not yet checked in)
-- ================================================================
-- Customer 3 (customer): 5 PAID (4 checked_in=1, 1 checked_in=0)
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (3,  201, 'SVC9001001', 115000, 'VietQR',  'PAID', 1, '2026-12-15 07:30:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 1,  115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (3,  202, 'SVC9001002', 115000, 'MoMo',    'PAID', 1, '2026-12-15 09:45:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 2,  115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (3,  203, 'SVC9001003', 115000, 'ZaloPay', 'PAID', 1, '2026-12-15 11:50:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 3,  115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (3,  208, 'SVC9001004', 115000, 'VNPay',   'PAID', 1, '2026-12-16 07:40:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 4,  115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (3,  209, 'SVC9001005', 115000, 'VietQR',  'PAID', 0, '2026-12-16 10:15:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 5,  115000);

-- Customer 4 (thaoanh): 4 PAID (3 checked_in=1, 1 checked_in=0)
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (4,  201, 'SVC9001006', 115000, 'MoMo',    'PAID', 1, '2026-12-15 07:40:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 6,  115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (4,  204, 'SVC9001007', 115000, 'VietQR',  'PAID', 1, '2026-12-15 14:10:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 7,  115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (4,  205, 'SVC9001008', 115000, 'VNPay',   'PAID', 1, '2026-12-15 16:20:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 8,  115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (4,  210, 'SVC9001009', 115000, 'ZaloPay', 'PAID', 0, '2026-12-16 10:30:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 9,  115000);

-- Customer 5 (quanghuy): 5 PAID (4 checked_in=1, 1 checked_in=0)
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (5,  202, 'SVC9001010', 115000, 'ZaloPay', 'PAID', 1, '2026-12-15 09:55:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 10, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (5,  205, 'SVC9001011', 115000, 'MoMo',    'PAID', 1, '2026-12-15 16:30:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 11, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (5,  206, 'SVC9001012', 115000, 'VietQR',  'PAID', 1, '2026-12-15 18:10:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 12, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (5,  207, 'SVC9001013', 115000, 'VNPay',   'PAID', 1, '2026-12-15 20:15:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 13, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (5,  211, 'SVC9001014', 115000, 'VietQR',  'PAID', 0, '2026-12-16 10:45:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 14, 115000);

-- Customer 6 (minhtuan99): 4 PAID (3 checked_in=1, 1 checked_in=0)
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (6,  203, 'SVC9001015', 115000, 'VNPay',   'PAID', 1, '2026-12-15 12:00:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 15, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (6,  206, 'SVC9001016', 115000, 'VietQR',  'PAID', 1, '2026-12-15 18:25:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 16, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (6,  208, 'SVC9001017', 115000, 'MoMo',    'PAID', 1, '2026-12-16 07:50:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 17, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (6,  212, 'SVC9001018', 115000, 'ZaloPay', 'PAID', 0, '2026-12-16 11:00:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 18, 115000);

-- Customer 7 (lanhuong.vh): 5 PAID (4 checked_in=1, 1 checked_in=0)
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (7,  201, 'SVC9001019', 115000, 'VietQR',  'PAID', 1, '2026-12-15 07:45:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 19, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (7,  204, 'SVC9001020', 115000, 'MoMo',    'PAID', 1, '2026-12-15 14:30:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 20, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (7,  207, 'SVC9001021', 115000, 'VNPay',   'PAID', 1, '2026-12-15 20:30:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 21, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (7,  208, 'SVC9001022', 115000, 'ZaloPay', 'PAID', 1, '2026-12-16 07:55:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 22, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (7,  209, 'SVC9001023', 115000, 'VietQR',  'PAID', 0, '2026-12-16 11:15:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 23, 115000);

-- Customer 8 (ducmanh.dev): 4 PAID (3 checked_in=1, 1 checked_in=0)
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (8,  202, 'SVC9001024', 115000, 'VNPay',   'PAID', 1, '2026-12-15 10:05:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 24, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (8,  205, 'SVC9001025', 115000, 'MoMo',    'PAID', 1, '2026-12-15 16:40:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 25, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (8,  207, 'SVC9001026', 115000, 'VietQR',  'PAID', 1, '2026-12-15 20:45:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 26, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (8,  210, 'SVC9001027', 115000, 'ZaloPay', 'PAID', 0, '2026-12-16 11:30:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 27, 115000);

-- Customer 9 (ngocmai.le): 5 PAID (4 checked_in=1, 1 checked_in=0)
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (9,  202, 'SVC9001028', 115000, 'MoMo',    'PAID', 1, '2026-12-15 10:10:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 28, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (9,  203, 'SVC9001029', 115000, 'VietQR',  'PAID', 1, '2026-12-15 12:15:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 29, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (9,  206, 'SVC9001030', 115000, 'ZaloPay', 'PAID', 1, '2026-12-15 18:35:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 30, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (9,  208, 'SVC9001031', 115000, 'VNPay',   'PAID', 1, '2026-12-16 08:00:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 31, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (9,  211, 'SVC9001032', 115000, 'VietQR',  'PAID', 0, '2026-12-16 11:45:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 32, 115000);

-- Customer 10 (hoangnam.fpt): 4 PAID (3 checked_in=1, 1 checked_in=0)
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (10, 201, 'SVC9001033', 115000, 'VietQR',  'PAID', 1, '2026-12-15 07:50:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 33, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (10, 204, 'SVC9001034', 115000, 'ZaloPay', 'PAID', 1, '2026-12-15 14:40:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 34, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (10, 207, 'SVC9001035', 115000, 'MoMo',    'PAID', 1, '2026-12-15 20:50:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 35, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (10, 212, 'SVC9001036', 115000, 'VNPay',   'PAID', 0, '2026-12-16 12:00:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 36, 115000);

-- Customer 11 (thuytrang.ng): 5 PAID (4 checked_in=1, 1 checked_in=0)
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (11, 203, 'SVC9001037', 115000, 'MoMo',    'PAID', 1, '2026-12-15 12:25:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 37, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (11, 204, 'SVC9001038', 115000, 'VietQR',  'PAID', 1, '2026-12-15 14:50:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 38, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (11, 205, 'SVC9001039', 115000, 'VNPay',   'PAID', 1, '2026-12-15 16:50:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 39, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (11, 208, 'SVC9001040', 115000, 'ZaloPay', 'PAID', 1, '2026-12-16 08:05:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 40, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (11, 209, 'SVC9001041', 115000, 'VietQR',  'PAID', 0, '2026-12-16 12:15:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 41, 115000);

-- Customer 12 (giabao.trn): 4 PAID (3 checked_in=1, 1 checked_in=0)
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (12, 202, 'SVC9001042', 115000, 'VietQR',  'PAID', 1, '2026-12-15 10:20:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 42, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (12, 206, 'SVC9001043', 115000, 'MoMo',    'PAID', 1, '2026-12-15 18:50:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 43, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (12, 207, 'SVC9001044', 115000, 'ZaloPay', 'PAID', 1, '2026-12-15 21:00:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 44, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (12, 210, 'SVC9001045', 115000, 'VNPay',   'PAID', 0, '2026-12-16 12:30:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 45, 115000);

-- 5 Other Customers (user_id 15..19): 1 PAID ticket each (đã mua nhưng chưa xác nhận vào rạp, checked_in=0)
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (15, 209, 'SVC9002001', 115000, 'VietQR',  'PAID', 0, '2026-12-16 13:00:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 46, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (16, 210, 'SVC9002002', 115000, 'MoMo',    'PAID', 0, '2026-12-16 13:10:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 47, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (17, 211, 'SVC9002003', 115000, 'ZaloPay', 'PAID', 0, '2026-12-16 13:20:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 48, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (18, 212, 'SVC9002004', 115000, 'VNPay',   'PAID', 0, '2026-12-16 13:30:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 49, 115000);
INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_method, payment_status, checked_in, booking_time) VALUES (19, 209, 'SVC9002005', 115000, 'VietQR',  'PAID', 0, '2026-12-16 13:40:00');
INSERT INTO Tickets (booking_id, seat_id, price) VALUES (SCOPE_IDENTITY(), 50, 115000);
GO
-- Thêm Actors Mới
INSERT INTO Actors (actor_name, avatar_url)
SELECT mc.actor_name, MAX(mc.avatar_url)
FROM MovieCast mc
WHERE NOT EXISTS (SELECT 1 FROM Actors a WHERE a.actor_name = mc.actor_name)
GROUP BY mc.actor_name;
GO

IF NOT EXISTS (SELECT 1 FROM FaqItems)
BEGIN
    INSERT INTO FaqItems (category_vi, category_en, question_vi, question_en, answer_vi, answer_en, sort_order, is_active) VALUES
    (N'Phim & Phân Loại Độ Tuổi', N'Movies & Age Ratings',
     N'Phân loại phim P, K, T13, T16, T18 là gì?',
     N'What do movie age ratings P, K, T13, T16, T18 mean?',
     N'Căn cứ Luật Điện ảnh, SVC áp dụng các nhãn độ tuổi sau:
- P: Phổ biến đến người xem ở mọi độ tuổi.
- K: Người xem dưới 13 tuổi phải có cha, mẹ hoặc người giám hộ đi kèm.
- T13: Dành cho khán giả từ đủ 13 tuổi trở lên.
- T16: Dành cho khán giả từ đủ 16 tuổi trở lên.
- T18: Dành cho khán giả từ đủ 18 tuổi trở lên.
Khán giả vui lòng mang theo giấy tờ tùy thân (CCCD/Thẻ HS-SV) để nhân viên kiểm tra khi vào rạp.',
     N'Under Vietnam Cinema Law, SVC applies the following age ratings:
- P: Suitable for audiences of all ages.
- K: Viewers under 13 must be accompanied by a parent or guardian.
- T13: For viewers aged 13 and above.
- T16: For viewers aged 16 and above.
- T18: For viewers aged 18 and above.
Please bring a valid photo ID (ID card / Student ID) for age verification at the cinema.',
     1, 1),
    (N'Phim & Phân Loại Độ Tuổi', N'Movies & Age Ratings',
     N'Suất Chiếu Đặc Biệt & Khởi Chiếu Sớm là gì?',
     N'What are Special Screenings & Sneak Previews?',
     N'Suất Chiếu Đặc Biệt (Sneak Show) là những suất chiếu ra rạp trước ngày công chiếu chính thức. Khởi Chiếu Sớm là bộ phim được chính thức ra rạp sớm hơn lịch dự kiến ban đầu.',
     N'Special Screenings (Sneak Shows) are limited showtimes screened ahead of the official release date. Early Releases open nationwide earlier than originally scheduled.',
     2, 1),
    (N'Bắp Nước & Thực Phẩm', N'Concessions & F&B',
     N'Thức ăn, đồ uống mua bên ngoài có được mang vào rạp SVC không?',
     N'Can I bring outside food and drinks into SVC cinemas?',
     N'Nhằm bảo vệ trải nghiệm khách hàng và đảm bảo vệ sinh an toàn thực phẩm, quý khách vui lòng chỉ sử dụng đồ ăn thức uống mua tại quầy SVC trong khu vực sảnh và phòng chiếu.',
     N'To maintain a clean cinema environment and food safety, guests are kindly requested to consume only food and beverages purchased at SVC concession counters.',
     3, 1),
    (N'Bắp Nước & Thực Phẩm', N'Concessions & F&B',
     N'Có thể đặt bắp nước riêng mà không cần mua vé xem phim không?',
     N'Can I order popcorn & drink combos without buying a movie ticket?',
     N'Có. Quý khách có thể vào mục Bắp Nước trên thanh menu để đặt trước Combo độc lập, thanh toán QR và mang mã đơn đến quầy SVC nhận đồ nhanh chóng.',
     N'Yes! You can visit the Combos section in the navigation bar to pre-order standalone F&B combos, pay via QR, and present your pickup code at the SVC counter.',
     4, 1),
    (N'Đặt Vé & Thanh Toán', N'Booking & Payment',
     N'Ghế đang chọn được giữ trong bao lâu và chính sách hủy vé như thế nào?',
     N'How long are selected seats held and what is the cancellation policy?',
     N'Mỗi giao dịch đặt vé trực tuyến giữ ghế tạm thời trong 10 phút để hoàn tất thanh toán QR. Nếu quá 10 phút chưa thanh toán, hệ thống tự động hủy đơn và nhả ghế. Đối với vé đã thanh toán, bạn có thể hủy trong mục Tài Khoản -> Vé Của Tôi trước giờ chiếu nếu chưa soát vé vào rạp.',
     N'Selected seats are held for 10 minutes while you complete QR payment. Unpaid pending orders automatically expire and release seats after 10 minutes. Paid tickets can be cancelled in Account -> My Tickets before showtime if not yet checked in.',
     5, 1),
    (N'Đặt Vé & Thanh Toán', N'Booking & Payment',
     N'Định nghĩa ngày trong tuần / cuối tuần và Mua Vé Nhóm?',
     N'How are weekdays/weekends defined and how does Group Sales work?',
     N'Ngày trong tuần tính từ Thứ 2 đến Thứ 5 (giá ưu đãi hơn); cuối tuần tính từ Thứ 6 đến Chủ Nhật. Mua Vé Nhóm áp dụng từ tối thiểu 10 vé trở lên với chiết khấu riêng cho doanh nghiệp và trường học.',
     N'Weekdays run from Monday to Thursday with lower rates; weekends run from Friday to Sunday. Group Sales apply to bookings of 10 or more tickets with special corporate and school discounts.',
     6, 1);
END
GO

IF NOT EXISTS (SELECT 1 FROM InfoPages)
BEGIN
    INSERT INTO InfoPages (page_key, label_vi, label_en, title_vi, title_en, sort_order, is_custom) VALUES
    ('about', N'Giới Thiệu', N'About Us', N'Giới Thiệu Starlight View Cinema (SVC)', N'About Starlight View Cinema (SVC)', 1, 0),
    ('careers', N'Tuyển Dụng', N'Careers', N'Tuyển Dụng & Cơ Hội Nghề Nghiệp', N'Careers & Opportunities', 2, 0),
    ('ads', N'Liên Hệ Quảng Cáo SVC', N'SVC Advertising', N'Liên Hệ Quảng Cáo Tại Rạp SVC', N'Cinema Advertising at SVC', 3, 0),
    ('partners', N'Dành cho đối tác', N'For Partners', N'Hợp Tác & Nhượng Quyền Doanh Nghiệp', N'Corporate Partnerships & Franchising', 4, 0),
    ('terms', N'Điều Khoản Chung', N'General Terms', N'Điều Khoản Chung Sử Dụng Dịch Vụ', N'General Terms of Service', 5, 0),
    ('transaction-terms', N'Điều Khoản Giao Dịch', N'Transaction Terms', N'Điều Khoản Giao Dịch Trực Tuyến', N'Online Transaction Terms', 6, 0),
    ('payment-policy', N'Chính Sách Thanh Toán', N'Payment Policy', N'Chính Sách Thanh Toán', N'Payment Policy', 7, 0),
    ('privacy-policy', N'Chính Sách Bảo Mật', N'Privacy Policy', N'Chính Sách Bảo Mật', N'Privacy Policy', 8, 0),
    ('theater-rules', N'Những Quy Định Tại Rạp Phim', N'Theater Rules', N'Những Quy Định Tại Rạp Phim', N'Theater Rules & Regulations', 9, 0);
END
GO

IF NOT EXISTS (SELECT 1 FROM Cinemas)
BEGIN
    INSERT INTO Cinemas (city_vi, city_en, name_vi, name_en, address_vi, address_en, fax, hotline, latitude, longitude, map_query, image_urls, is_active) VALUES
    (N'Hà Nội', N'Hanoi', N'SVC Vincom Times City', N'SVC Vincom Times City',
     N'Tầng B1, Vincom Mega Mall Times City, 458 Minh Khai, Hai Bà Trưng, Hà Nội',
     N'B1 Floor, Vincom Mega Mall Times City, 458 Minh Khai, Hai Ba Trung, Hanoi',
     '+84 24 3974 9999', '1900 6017', 20.995100, 105.867900, N'Vincom Mega Mall Times City Hanoi',
     N'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80
https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80
https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=80', 1),
    (N'Hà Nội', N'Hanoi', N'SVC Vincom Royal City', N'SVC Vincom Royal City',
     N'Tầng B2, Vincom Mega Mall Royal City, 72A Nguyễn Trãi, Thanh Xuân, Hà Nội',
     N'B2 Floor, Vincom Mega Mall Royal City, 72A Nguyen Trai, Thanh Xuan, Hanoi',
     '+84 24 6664 2222', '1900 6017', 21.003100, 105.815600, N'Vincom Mega Mall Royal City Hanoi',
     N'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80
https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=80', 1),
    (N'Hà Nội', N'Hanoi', N'SVC Aeon Mall Long Biên', N'SVC Aeon Mall Long Bien',
     N'Tầng 4, TTTM Aeon Mall Long Biên, 27 Cổ Linh, Long Biên, Hà Nội',
     N'4th Floor, Aeon Mall Long Bien, 27 Co Linh, Long Bien, Hanoi',
     '+84 24 3674 8888', '1900 6017', 21.026900, 105.899400, N'Aeon Mall Long Bien Hanoi',
     N'https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=80
https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80', 1),
    (N'Hồ Chí Minh', N'Ho Chi Minh City', N'SVC Vincom Landmark 81', N'SVC Vincom Landmark 81',
     N'Tầng B1, Vincom Center Landmark 81, 772 Điện Biên Phủ, Bình Thạnh, TP. HCM',
     N'B1 Floor, Vincom Center Landmark 81, 772 Dien Bien Phu, Binh Thanh, Ho Chi Minh City',
     '+84 28 3899 5555', '1900 6017', 10.795000, 106.721800, N'Landmark 81 Ho Chi Minh City',
     N'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=80
https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80', 1),
    (N'Hồ Chí Minh', N'Ho Chi Minh City', N'SVC Crescent Mall', N'SVC Crescent Mall',
     N'Tầng 5, Crescent Mall, 101 Tôn Dật Tiên, Quận 7, TP. HCM',
     N'5th Floor, Crescent Mall, 101 Ton Dat Tien, District 7, Ho Chi Minh City',
     '+84 28 5413 7777', '1900 6017', 10.728900, 106.718600, N'Crescent Mall District 7 Ho Chi Minh',
     N'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80
https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=80', 1),
    (N'Hồ Chí Minh', N'Ho Chi Minh City', N'SVC Giga Mall Thủ Đức', N'SVC Giga Mall Thu Duc',
     N'Tầng 6, TTTM Giga Mall, 240-242 Phạm Văn Đồng, TP. Thủ Đức, TP. HCM',
     N'6th Floor, Giga Mall, 240-242 Pham Van Dong, Thu Duc City, Ho Chi Minh City',
     '+84 28 3726 3333', '1900 6017', 10.827800, 106.721300, N'Giga Mall Pham Van Dong Thu Duc',
     N'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80
https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=80', 1),
    (N'Hải Phòng', N'Hai Phong', N'SVC Vincom Imperia Hải Phòng', N'SVC Vincom Imperia Hai Phong',
     N'Tầng 4, Vincom Plaza Imperia, Số 1 Bạch Đằng, Hồng Bàng, Hải Phòng',
     N'4th Floor, Vincom Plaza Imperia, 1 Bach Dang, Hong Bang, Hai Phong',
     '+84 225 388 4444', '1900 6017', 20.863400, 106.663400, N'Vincom Plaza Imperia Hai Phong',
     N'https://images.unsplash.com/photo-1595769816263-9b910be24d5f?auto=format&fit=crop&w=1400&q=80
https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80', 1),
    (N'Hải Phòng', N'Hai Phong', N'SVC Aeon Mall Lê Chân', N'SVC Aeon Mall Le Chan',
     N'Tầng 3, TTTM Aeon Mall Hải Phòng Lê Chân, Số 10 Võ Nguyên Giáp, Lê Chân, Hải Phòng',
     N'3rd Floor, Aeon Mall Hai Phong Le Chan, 10 Vo Nguyen Giap, Le Chan, Hai Phong',
     '+84 225 399 6666', '1900 6017', 20.832300, 106.683600, N'Aeon Mall Hai Phong Le Chan',
     N'https://images.unsplash.com/photo-1478720568477-152d9b164e26?auto=format&fit=crop&w=1400&q=80
https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80', 1);
END
GO