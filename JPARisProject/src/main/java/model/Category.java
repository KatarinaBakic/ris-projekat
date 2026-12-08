package model;

import java.io.Serializable;
import jakarta.persistence.*;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.Table;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnore;


/**
 * The persistent class for the categories database table.
 * 
 */
@Entity
@Table(name="categories")
@NamedQuery(name="Category.findAll", query="SELECT c FROM Category c")
public class Category implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private long id;

	@Lob
	private String description;

	private String name;
	
	private String imageUrl;

	//bi-directional many-to-one association to Tourpackage
	@JsonIgnore
	@OneToMany(mappedBy="category")
	private List<Tourpackage> tourpackages;

	public Category() {
	}

	public long getId() {
		return this.id;
	}

	public void setId(long id) {
		this.id = id;
	}

	public String getDescription() {
		return this.description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getName() {
		return this.name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public List<Tourpackage> getTourpackages() {
		return this.tourpackages;
	}

	public void setTourpackages(List<Tourpackage> tourpackages) {
		this.tourpackages = tourpackages;
	}

	public Tourpackage addTourpackage(Tourpackage tourpackage) {
		getTourpackages().add(tourpackage);
		tourpackage.setCategory(this);

		return tourpackage;
	}

	public Tourpackage removeTourpackage(Tourpackage tourpackage) {
		getTourpackages().remove(tourpackage);
		tourpackage.setCategory(null);

		return tourpackage;
	}

	public String getImageUrl() {
		return imageUrl;
	}

	public void setImageUrl(String imageUrl) {
		this.imageUrl = imageUrl;
	}

}