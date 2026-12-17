-- DATABASE: Starlight View Cinema (SVC) PRJ301 - GROUP 3
USE master;
GO

IF NOT EXISTS (SELECT 1 FROM sys.databases WHERE name = 'StarlightViewCinemaDB')
BEGIN
    CREATE DATABASE StarlightViewCinemaDB COLLATE Vietnamese_CI_AS;
END
GO

USE StarlightViewCinemaDB;
GO

IF OBJECT_ID('ReviewLikes', 'U') IS NOT NULL DROP TABLE ReviewLikes;
IF OBJECT_ID('MovieWatchlist', 'U') IS NOT NULL DROP TABLE MovieWatchlist;
IF OBJECT_ID('ComboOrderItems', 'U') IS NOT NULL DROP TABLE ComboOrderItems;
IF OBJECT_ID('ComboOrders', 'U') IS NOT NULL DROP TABLE ComboOrders;
IF OBJECT_ID('SeatLocks', 'U') IS NOT NULL DROP TABLE SeatLocks;
IF OBJECT_ID('PricingRules', 'U') IS NOT NULL DROP TABLE PricingRules;
IF OBJECT_ID('MovieReviews', 'U') IS NOT NULL DROP TABLE MovieReviews;
IF OBJECT_ID('BannedWords', 'U') IS NOT NULL DROP TABLE BannedWords;
IF OBJECT_ID('BookingCombos', 'U') IS NOT NULL DROP TABLE BookingCombos;
IF OBJECT_ID('Combos', 'U') IS NOT NULL DROP TABLE Combos;
IF OBJECT_ID('Tickets', 'U') IS NOT NULL DROP TABLE Tickets;
IF OBJECT_ID('Bookings', 'U') IS NOT NULL DROP TABLE Bookings;
IF OBJECT_ID('Showtimes', 'U') IS NOT NULL DROP TABLE Showtimes;
IF OBJECT_ID('Seats', 'U') IS NOT NULL DROP TABLE Seats;
IF OBJECT_ID('Rooms', 'U') IS NOT NULL DROP TABLE Rooms;
IF OBJECT_ID('Cinemas', 'U') IS NOT NULL DROP TABLE Cinemas;
IF OBJECT_ID('Actors', 'U') IS NOT NULL DROP TABLE Actors;
IF OBJECT_ID('MovieCast', 'U') IS NOT NULL DROP TABLE MovieCast;
IF OBJECT_ID('MovieGallery', 'U') IS NOT NULL DROP TABLE MovieGallery;
IF OBJECT_ID('MovieTranslations', 'U') IS NOT NULL DROP TABLE MovieTranslations;
IF OBJECT_ID('Movies', 'U') IS NOT NULL DROP TABLE Movies;
IF OBJECT_ID('InfoPages', 'U') IS NOT NULL DROP TABLE InfoPages;
IF OBJECT_ID('FaqItems', 'U') IS NOT NULL DROP TABLE FaqItems;
IF OBJECT_ID('Languages', 'U') IS NOT NULL DROP TABLE Languages;
IF OBJECT_ID('SystemSettings', 'U') IS NOT NULL DROP TABLE SystemSettings;
IF OBJECT_ID('Users', 'U') IS NOT NULL DROP TABLE Users;
GO

-- 26 Tables, Indexes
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

CREATE UNIQUE INDEX UX_Users_Phone ON Users(phone) WHERE phone IS NOT NULL AND phone <> '';

CREATE TABLE SystemSettings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value NVARCHAR(MAX),
    updated_at DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE FaqItems (
    faq_id INT IDENTITY(1,1) PRIMARY KEY,
    category_vi NVARCHAR(120) NOT NULL,
    category_en NVARCHAR(120) NOT NULL,
    question_vi NVARCHAR(300) NOT NULL,
    question_en NVARCHAR(300) NOT NULL,
    answer_vi NVARCHAR(MAX) NOT NULL,
    answer_en NVARCHAR(MAX) NOT NULL,
    sort_order INT NOT NULL DEFAULT 1,
    is_active BIT NOT NULL DEFAULT 1,
    updated_at DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE InfoPages (
    page_key VARCHAR(40) PRIMARY KEY,
    label_vi NVARCHAR(150) NOT NULL,
    label_en NVARCHAR(150) NOT NULL,
    title_vi NVARCHAR(255) NOT NULL,
    title_en NVARCHAR(255) NOT NULL,
    content_vi NVARCHAR(MAX) NULL,
    content_en NVARCHAR(MAX) NULL,
    hero_image_url NVARCHAR(500) NULL,
    sort_order INT NOT NULL DEFAULT 1,
    is_custom BIT NOT NULL DEFAULT 0,
    updated_at DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Cinemas (
    cinema_id INT IDENTITY(1,1) PRIMARY KEY,
    city_vi NVARCHAR(100) NOT NULL,
    city_en NVARCHAR(100) NOT NULL,
    name_vi NVARCHAR(150) NOT NULL,
    name_en NVARCHAR(150) NOT NULL,
    address_vi NVARCHAR(300) NOT NULL,
    address_en NVARCHAR(300) NOT NULL,
    fax VARCHAR(50) NULL,
    hotline VARCHAR(50) NOT NULL DEFAULT '1900 6017',
    latitude DECIMAL(9,6) NOT NULL DEFAULT 21.028500,
    longitude DECIMAL(9,6) NOT NULL DEFAULT 105.854200,
    map_query NVARCHAR(255) NULL,
    image_urls NVARCHAR(MAX) NULL,
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT GETDATE(),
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

CREATE TABLE Actors (
    actor_id INT IDENTITY(1,1) PRIMARY KEY,
    actor_name NVARCHAR(100) NOT NULL UNIQUE,
    avatar_url VARCHAR(500),
    created_at DATETIME NOT NULL DEFAULT GETDATE()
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
    status BIT NOT NULL DEFAULT 1,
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
    checked_in BIT NOT NULL DEFAULT 0,
    booking_time DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Tickets (
    ticket_id INT IDENTITY(1,1) PRIMARY KEY,
    booking_id INT NOT NULL FOREIGN KEY REFERENCES Bookings(booking_id) ON DELETE CASCADE,
    seat_id INT NOT NULL FOREIGN KEY REFERENCES Seats(seat_id),
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE Combos (
    combo_id INT IDENTITY(1,1) CONSTRAINT PK_Combos PRIMARY KEY,
    combo_code VARCHAR(30) NOT NULL CONSTRAINT UQ_Combos_Code UNIQUE,
    combo_name NVARCHAR(150) NOT NULL,
    combo_name_en NVARCHAR(150),
    description NVARCHAR(400),
    description_en NVARCHAR(400),
    price DECIMAL(10,2) NOT NULL CONSTRAINT CK_Combos_Price CHECK (price >= 0),
    image_url VARCHAR(500),
    badge_text NVARCHAR(40),
    status BIT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE BookingCombos (
    booking_combo_id INT IDENTITY(1,1) CONSTRAINT PK_BookingCombos PRIMARY KEY,
    booking_id INT NOT NULL CONSTRAINT FK_BookingCombos_Bookings FOREIGN KEY REFERENCES Bookings(booking_id) ON DELETE CASCADE,
    combo_id INT NOT NULL CONSTRAINT FK_BookingCombos_Combos FOREIGN KEY REFERENCES Combos(combo_id),
    quantity INT NOT NULL CONSTRAINT CK_BookingCombos_Qty CHECK (quantity BETWEEN 1 AND 8),
    unit_price DECIMAL(10,2) NOT NULL CONSTRAINT CK_BookingCombos_UnitPrice CHECK (unit_price >= 0),
    subtotal DECIMAL(12,2) NOT NULL CONSTRAINT CK_BookingCombos_Subtotal CHECK (subtotal >= 0),
    CONSTRAINT UQ_Booking_Combo UNIQUE (booking_id, combo_id)
);
GO

CREATE INDEX IX_Showtimes_Movie_Date ON Showtimes(movie_id, show_date, start_time);
CREATE INDEX IX_Seats_Room ON Seats(room_id, seat_row, seat_number);
CREATE INDEX IX_Bookings_User_Time ON Bookings(user_id, booking_time DESC);
CREATE INDEX IX_Tickets_Booking ON Tickets(booking_id);
CREATE INDEX IX_Combos_Status ON Combos(status);
CREATE INDEX IX_BookingCombos_Booking ON BookingCombos(booking_id);
GO

CREATE TABLE MovieReviews (
    review_id INT IDENTITY(1,1) PRIMARY KEY,
    movie_id INT NOT NULL,
    user_id INT NOT NULL,
    rating TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment NVARCHAR(1000) NOT NULL,
    is_anonymous BIT NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT GETDATE(),
    updated_at DATETIME NULL,
    CONSTRAINT FK_MovieReviews_Movies FOREIGN KEY (movie_id) REFERENCES Movies(movie_id) ON DELETE CASCADE,
    CONSTRAINT FK_MovieReviews_Users FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);
CREATE INDEX IX_MovieReviews_MovieCreated ON MovieReviews (movie_id, created_at DESC);
GO

CREATE TABLE BannedWords (
    word_id INT IDENTITY(1,1) PRIMARY KEY,
    pattern NVARCHAR(150) COLLATE Latin1_General_100_BIN2 NOT NULL UNIQUE,
    match_type VARCHAR(20) NOT NULL CHECK (match_type IN ('WORD', 'PHRASE', 'SYMBOL_REGEX')),
    category VARCHAR(30) NOT NULL,
    severity TINYINT NOT NULL DEFAULT 2,
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);
GO

CREATE TABLE SeatLocks (
    lock_id INT IDENTITY(1,1) PRIMARY KEY,
    showtime_id INT NOT NULL REFERENCES Showtimes(showtime_id) ON DELETE CASCADE,
    seat_id INT NOT NULL REFERENCES Seats(seat_id),
    user_id INT NOT NULL REFERENCES Users(user_id) ON DELETE CASCADE,
    locked_at DATETIME NOT NULL DEFAULT GETDATE(),
    expires_at DATETIME NOT NULL,
    CONSTRAINT UQ_SeatLocks_ShowtimeSeat UNIQUE (showtime_id, seat_id)
);
CREATE INDEX IX_SeatLocks_ExpiresAt ON SeatLocks (expires_at);
GO

CREATE TABLE PricingRules (
    rule_id INT IDENTITY(1,1) PRIMARY KEY,
    rule_code VARCHAR(40) NOT NULL UNIQUE,
    rule_name NVARCHAR(120) NOT NULL,
    rule_name_en NVARCHAR(120) NOT NULL,
    rule_type VARCHAR(20) NOT NULL CHECK (rule_type IN ('TIME_SLOT', 'DAY_TYPE', 'AUDIENCE')),
    condition_key VARCHAR(80) NOT NULL,
    adjustment_type VARCHAR(15) NOT NULL CHECK (adjustment_type IN ('FIXED', 'PERCENT')),
    adjustment_value DECIMAL(10,2) NOT NULL,
    is_active BIT NOT NULL DEFAULT 1
);
GO

CREATE TABLE ComboOrders (
    combo_order_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL REFERENCES Users(user_id),
    order_code VARCHAR(30) NOT NULL UNIQUE,
    total_amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (payment_status IN ('PENDING', 'PAID', 'CANCELLED')),
    payment_method VARCHAR(30) NULL,
    picked_up BIT NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);
CREATE INDEX IX_ComboOrders_UserCreated ON ComboOrders (user_id, created_at DESC);
GO

CREATE TABLE ComboOrderItems (
    item_id INT IDENTITY(1,1) PRIMARY KEY,
    combo_order_id INT NOT NULL REFERENCES ComboOrders(combo_order_id) ON DELETE CASCADE,
    combo_id INT NOT NULL REFERENCES Combos(combo_id),
    quantity INT NOT NULL CHECK (quantity BETWEEN 1 AND 8),
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL
);
GO

CREATE TABLE MovieWatchlist (
    watchlist_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL REFERENCES Users(user_id) ON DELETE CASCADE,
    movie_id INT NOT NULL REFERENCES Movies(movie_id) ON DELETE CASCADE,
    created_at DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT UQ_MovieWatchlist_UserMovie UNIQUE (user_id, movie_id)
);
GO

CREATE TABLE ReviewLikes (
    like_id INT IDENTITY(1,1) PRIMARY KEY,
    review_id INT NOT NULL REFERENCES MovieReviews(review_id) ON DELETE CASCADE,
    user_id INT NOT NULL REFERENCES Users(user_id) ON DELETE NO ACTION,
    created_at DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT UQ_ReviewLikes_ReviewUser UNIQUE (review_id, user_id)
);
GO

