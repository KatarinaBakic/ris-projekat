package com.example.demo.dtos;

public class PackageReviewDTO {
	private String review;
    private int rating;
    private long userId;
    private long tourPackageId;

    // Prazan konstruktor (obavezan za Spring/Jackson)
    public PackageReviewDTO() {
    }

    // Geteri i seteri (ovo Eclipse koristi da pročita podatke)
    public String getReview() {
        return review;
    }

    public void setReview(String review) {
        this.review = review;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public long getUserId() {
        return userId;
    }

    public void setUserId(long userId) {
        this.userId = userId;
    }

    public long getTourPackageId() {
        return tourPackageId;
    }

    public void setTourPackageId(long tourPackageId) {
        this.tourPackageId = tourPackageId;
    }
}
