package com.example.demo.dtos;

public class TourPackageImageDTO {
	private String imageUrl;
	private int isMain;

	// Prazan konstruktor
	public TourPackageImageDTO() {
	}

	// Konstruktor sa poljima
	public TourPackageImageDTO(String imageUrl, int isMain) {
		this.imageUrl = imageUrl;
		this.isMain = isMain;
	}

	// Geteri i seteri
	public String getImageUrl() {
		return imageUrl;
	}

	public void setImageUrl(String imageUrl) {
		this.imageUrl = imageUrl;
	}

	public int getIsMain() {
		return isMain;
	}

	public void setIsMain(int isMain) {
		this.isMain = isMain;
	}
}
