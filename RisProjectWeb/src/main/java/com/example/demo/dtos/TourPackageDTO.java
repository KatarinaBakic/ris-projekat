package com.example.demo.dtos;

import java.util.ArrayList;
import java.util.List;

public class TourPackageDTO {
	
	private Long id;
    private String title;
    private String description;
    private Float price;
    private List<String> images = new ArrayList<>();
    private Double averageRating;
    private List<TourPackageImageDTO> tourpackageimages;
    private Double latitude;
    private Double longitude;
    private Long categoryId;
    private String categoryName;
    
	public TourPackageDTO(String title, Float price, String description) {
    	this.title = title;
        this.price = price;
        this.description = description;
	}

	public TourPackageDTO() {
		// TODO Auto-generated constructor stub
	}

	public Long getId() {
        return id;
    }

    public void setId(long l) {
        this.id = l;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public List<String> getImages() {
		return images;
	}

	public void setImages(List<String> images) {
		this.images = images;
	}

	public Float getPrice() {
        return price;
    }

    public void setPrice(Float float1) {
        this.price = float1;
    }
    
    public Double getAverageRating() {
		return averageRating;
	}

	public void setAverageRating(Double averageRating) {
		this.averageRating = averageRating;
	}
    
    @Override
    public String toString() {
        return "TourPackageDTO{" +
                "id=" + id +
                ", title='" + title + '\'' +
                ", description='" + description + '\'' +
                ", price=" + price +
                '}';
    }

    public List<TourPackageImageDTO> getTourpackageimages() { return tourpackageimages; }
    public void setTourpackageimages(List<TourPackageImageDTO> tourpackageimages) { 
        this.tourpackageimages = tourpackageimages; 
    }
    
    public Long getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(Long categoryId) {
        this.categoryId = categoryId;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

	public Double getLatitude() {
		return latitude;
	}

	public void setLatitude(Double latitude) {
		this.latitude = latitude;
	}

	public Double getLongitude() {
		return longitude;
	}

	public void setLongitude(Double longitude) {
		this.longitude = longitude;
	}

    
}
