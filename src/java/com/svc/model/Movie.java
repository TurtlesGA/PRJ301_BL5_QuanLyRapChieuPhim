package com.svc.model;

import java.sql.Date;

public class Movie {

    private int movieId;
    private String title;
    private String englishTitle;
    private String genre;
    private int duration;
    private Date releaseDate;
    private Date endDate;
    private String director;
    private String cast;
    private String description;
    private String posterUrl;
    private String backdropUrl;
    private String trailerUrl;
    private String ageRating;
    private String formats;
    private String status;
    private String language;
    private String country;

    private String enTitle;
    private String enGenre;
    private String enDescription;

    public Movie() {
    }

    public int getMovieId() {
        return movieId;
    }

    public void setMovieId(int movieId) {
        this.movieId = movieId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getEnglishTitle() {
        return englishTitle;
    }

    public void setEnglishTitle(String englishTitle) {
        this.englishTitle = englishTitle;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public int getDuration() {
        return duration;
    }

    public void setDuration(int duration) {
        this.duration = duration;
    }

    public Date getReleaseDate() {
        return releaseDate;
    }

    public void setReleaseDate(Date releaseDate) {
        this.releaseDate = releaseDate;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    public String getDirector() {
        return director;
    }

    public void setDirector(String director) {
        this.director = director;
    }

    public String getCast() {
        return cast;
    }

    public void setCast(String cast) {
        this.cast = cast;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getPosterUrl() {
        return posterUrl;
    }

    public void setPosterUrl(String posterUrl) {
        this.posterUrl = posterUrl;
    }

    public String getBackdropUrl() {
        return backdropUrl;
    }

    public void setBackdropUrl(String backdropUrl) {
        this.backdropUrl = backdropUrl;
    }

    public String getTrailerUrl() {
        return trailerUrl;
    }

    public void setTrailerUrl(String trailerUrl) {
        this.trailerUrl = trailerUrl;
    }

    public String getAgeRating() {
        return ageRating;
    }

    public void setAgeRating(String ageRating) {
        this.ageRating = ageRating;
    }

    public String getFormats() {
        return formats;
    }

    public void setFormats(String formats) {
        this.formats = formats;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getEnTitle() {
        return enTitle != null && !enTitle.isEmpty() ? enTitle : englishTitle;
    }

    public void setEnTitle(String enTitle) {
        this.enTitle = enTitle;
    }

    public String getEnGenre() {
        return enGenre;
    }

    public void setEnGenre(String enGenre) {
        this.enGenre = enGenre;
    }

    public String getEnDescription() {
        return enDescription;
    }

    public void setEnDescription(String enDescription) {
        this.enDescription = enDescription;
    }

    public String getLanguage() {
        return language;
    }

    public void setLanguage(String language) {
        this.language = language;
    }

    public String getCountry() {
        return country;
    }

    public void setCountry(String country) {
        this.country = country;
    }

    private double avgRating;
    private int reviewCount;

    public double getAvgRating() {
        return avgRating;
    }

    public void setAvgRating(double avgRating) {
        this.avgRating = avgRating;
    }

    public int getReviewCount() {
        return reviewCount;
    }

    public void setReviewCount(int reviewCount) {
        this.reviewCount = reviewCount;
    }

    public String getFormattedAvgRating() {
        if (reviewCount <= 0 || avgRating <= 0) {
            return "0";
        }
        double rounded = Math.round(avgRating * 10.0) / 10.0;
        if (rounded == Math.floor(rounded)) {
            return String.valueOf((int) rounded);
        }
        return String.format(java.util.Locale.US, "%.1f", rounded);
    }

    public String getTrailerEmbedUrl() {
        if (trailerUrl == null || trailerUrl.trim().isEmpty()) {
            return "";
        }
        String url = trailerUrl.trim();
        if (url.contains("youtube.com/embed/")) {
            return appendYoutubeJsApi(url);
        }
        int vIdx = url.indexOf("v=");
        if (vIdx != -1) {
            String id = url.substring(vIdx + 2);
            int amp = id.indexOf('&');
            if (amp != -1) {
                id = id.substring(0, amp);
            }
            return appendYoutubeJsApi("https://www.youtube.com/embed/" + id);
        }
        if (url.contains("youtu.be/")) {
            String id = url.substring(url.lastIndexOf('/') + 1);
            int qIdx = id.indexOf('?');
            if (qIdx != -1) {
                id = id.substring(0, qIdx);
            }
            return appendYoutubeJsApi("https://www.youtube.com/embed/" + id);
        }
        return url;
    }

    private static String appendYoutubeJsApi(String embedUrl) {
        if (embedUrl.contains("enablejsapi=1")) {
            return embedUrl;
        }
        String sep = embedUrl.contains("?") ? "&" : "?";
        return embedUrl + sep + "enablejsapi=1&rel=0";
    }
}
