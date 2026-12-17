package com.svc.model;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Time;
import java.time.LocalDateTime;
import java.time.LocalTime;

public class Showtime {

    private int showtimeId;
    private int movieId;
    private int roomId;
    private String roomName;
    private String roomType;
    private String movieTitle;
    private String movieEnTitle;
    private String moviePoster;
    private String movieAgeRating;
    private int movieDuration;
    private Date showDate;
    private Time startTime;
    private Time endTime;
    private BigDecimal basePrice;
    private String status;
    private boolean roomActive = true;
    private int totalSeats;
    private int availableSeats;

    public int getShowtimeId() {
        return showtimeId;
    }

    public void setShowtimeId(int showtimeId) {
        this.showtimeId = showtimeId;
    }

    public int getMovieId() {
        return movieId;
    }

    public void setMovieId(int movieId) {
        this.movieId = movieId;
    }

    public int getRoomId() {
        return roomId;
    }

    public void setRoomId(int roomId) {
        this.roomId = roomId;
    }

    public String getRoomName() {
        return roomName;
    }

    public void setRoomName(String roomName) {
        this.roomName = roomName;
    }

    public String getRoomType() {
        return roomType;
    }

    public void setRoomType(String roomType) {
        this.roomType = roomType;
    }

    public String getMovieTitle() {
        return movieTitle;
    }

    public void setMovieTitle(String movieTitle) {
        this.movieTitle = movieTitle;
    }

    public String getMovieEnTitle() {
        return movieEnTitle != null && !movieEnTitle.isEmpty() ? movieEnTitle : movieTitle;
    }

    public void setMovieEnTitle(String movieEnTitle) {
        this.movieEnTitle = movieEnTitle;
    }

    public String getMoviePoster() {
        return moviePoster;
    }

    public void setMoviePoster(String moviePoster) {
        this.moviePoster = moviePoster;
    }

    public String getMovieAgeRating() {
        return movieAgeRating;
    }

    public void setMovieAgeRating(String movieAgeRating) {
        this.movieAgeRating = movieAgeRating;
    }

    public int getMovieDuration() {
        return movieDuration;
    }

    public void setMovieDuration(int movieDuration) {
        this.movieDuration = movieDuration;
    }

    public Date getShowDate() {
        return showDate;
    }

    public void setShowDate(Date showDate) {
        this.showDate = showDate;
    }

    public Time getStartTime() {
        return startTime;
    }

    public void setStartTime(Time startTime) {
        this.startTime = startTime;
    }

    public Time getEndTime() {
        return endTime;
    }

    public void setEndTime(Time endTime) {
        this.endTime = endTime;
    }

    public BigDecimal getBasePrice() {
        return basePrice;
    }

    public void setBasePrice(BigDecimal basePrice) {
        this.basePrice = basePrice;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public boolean isRoomActive() {
        return roomActive;
    }

    public void setRoomActive(boolean roomActive) {
        this.roomActive = roomActive;
    }

    public boolean isExpired() {
        if (showDate == null) {
            return false;
        }
        LocalTime refTime = (endTime != null)
                ? endTime.toLocalTime()
                : (startTime != null ? startTime.toLocalTime() : LocalTime.MAX);
        return !LocalDateTime.of(showDate.toLocalDate(), refTime).isAfter(LocalDateTime.now());
    }

    public boolean isBookable() {
        return "OPEN".equalsIgnoreCase(status) && roomActive && !isExpired();
    }

    public int getTotalSeats() {
        return totalSeats;
    }

    public void setTotalSeats(int totalSeats) {
        this.totalSeats = totalSeats;
    }

    public int getAvailableSeats() {
        return availableSeats;
    }

    public void setAvailableSeats(int availableSeats) {
        this.availableSeats = availableSeats;
    }

    public String getFormattedStartTime() {
        if (startTime == null) {
            return "";
        }
        String raw = startTime.toString();
        return raw.length() >= 5 ? raw.substring(0, 5) : raw;
    }
}
