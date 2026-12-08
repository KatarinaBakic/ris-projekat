package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonProperty;



/**
 * The persistent class for the tourpackages database table.
 * 
 */
@Entity
@Table(name="tourpackages")
@NamedQuery(name="Tourpackage.findAll", query="SELECT t FROM Tourpackage t")
public class Tourpackage implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private long id;

	private Timestamp createdAt;

	@Lob
	private String description;

	private int isDeleted;
	private int isMain;
	private Float price;
	private String title;
	
	@Column(name = "latitude")
	private Double latitude;

	@Column(name = "longitude")
	private Double longitude;
	

	//bi-directional many-to-one association to Favorite
	@JsonIgnore
	@OneToMany(mappedBy="tourpackage")
	private List<Favorite> favorites;

	//bi-directional many-to-one association to Packagereview
	@JsonIgnore
	@OneToMany(mappedBy="tourpackage")
	private List<Packagereview> packagereviews;

	//bi-directional many-to-one association to Tourpackageimage
	//@JsonIgnore
	@JsonProperty("tourpackageimages")
	@OneToMany(mappedBy="tourpackage", fetch = FetchType.EAGER)
	//@OneToMany(mappedBy="tourpackage")
	private List<Tourpackageimage> tourpackageimages;

	//bi-directional many-to-one association to Category
	@ManyToOne
	@JoinColumn(name="categoryId")
	private Category category;

	//bi-directional many-to-one association to User
	@ManyToOne
	@JoinColumn(name="userId")
	private User user;


	@JsonProperty("categoryId")
	public Long getCategoryIdForJson() {
	    return (category != null) ? category.getId() : null;
	}
	
	public Tourpackage() {
	}

	public long getId() {
		return this.id;
	}

	public void setId(long id) {
		this.id = id;
	}

	public Timestamp getCreatedAt() {
		return this.createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

	public String getDescription() {
		return this.description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public int getIsDeleted() {
		return this.isDeleted;
	}

	public void setIsDeleted(int isDeleted) {
		this.isDeleted = isDeleted;
	}

	public void setIsMain(int isMain) {
		this.isMain = isMain;
	}
	
	public Float getPrice() {
		return this.price;
	}

	public void setPrice(Float price) {
		this.price = price;
	}

	public String getTitle() {
		return this.title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public List<Favorite> getFavorites() {
		return this.favorites;
	}

	public void setFavorites(List<Favorite> favorites) {
		this.favorites = favorites;
	}

	public Favorite addFavorite(Favorite favorite) {
		getFavorites().add(favorite);
		favorite.setTourpackage(this);

		return favorite;
	}

	public Favorite removeFavorite(Favorite favorite) {
		getFavorites().remove(favorite);
		favorite.setTourpackage(null);

		return favorite;
	}

	public List<Packagereview> getPackagereviews() {
		return this.packagereviews;
	}

	public void setPackagereviews(List<Packagereview> packagereviews) {
		this.packagereviews = packagereviews;
	}

	public Packagereview addPackagereview(Packagereview packagereview) {
		getPackagereviews().add(packagereview);
		packagereview.setTourpackage(this);

		return packagereview;
	}

	public Packagereview removePackagereview(Packagereview packagereview) {
		getPackagereviews().remove(packagereview);
		packagereview.setTourpackage(null);

		return packagereview;
	}

	public List<Tourpackageimage> getTourpackageimages() {
		return this.tourpackageimages;
	}

	public void setTourpackageimages(List<Tourpackageimage> tourpackageimages) {
		this.tourpackageimages = tourpackageimages;
	}

	public Tourpackageimage addTourpackageimage(Tourpackageimage tourpackageimage) {
		getTourpackageimages().add(tourpackageimage);
		tourpackageimage.setTourpackage(this);

		return tourpackageimage;
	}

	public Tourpackageimage removeTourpackageimage(Tourpackageimage tourpackageimage) {
		getTourpackageimages().remove(tourpackageimage);
		tourpackageimage.setTourpackage(null);

		return tourpackageimage;
	}

	public Category getCategory() {
		return this.category;
	}

	public void setCategory(Category category) {
		this.category = category;
	}

	public User getUser() {
		return this.user;
	}

	public void setUser(User user) {
		this.user = user;
	}

	public void setLatitude(Double latitude) {
		this.latitude = latitude;
	}

	public void setLongitude(Double longitude) {
		this.longitude = longitude;
	}

	public Double getLatitude() {
		return latitude;
	}

	public Double getLongitude() {
		return longitude;
	}

}