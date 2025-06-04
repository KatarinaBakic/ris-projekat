package com.example.demo.dtos;

import java.util.ArrayList;
import java.util.List;

public class TourPackageDTO {
	
	private Integer id;
    private String title;
    private String description;
    private Float price;
    private List<String> images = new ArrayList<>();
    
    public TourPackageDTO(String title, Float price, String description) {
    	this.title = title;
        this.price = price;
        this.description = description;
	}

	public TourPackageDTO() {
		// TODO Auto-generated constructor stub
	}

	public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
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
    

    @Override
    public String toString() {
        return "TourPackageDTO{" +
                "id=" + id +
                ", title='" + title + '\'' +
                ", description='" + description + '\'' +
                ", price=" + price +
                '}';
    }
}
