package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;

import com.fasterxml.jackson.annotation.JsonIgnore;


/**
 * The persistent class for the tourpackageimages database table.
 * 
 */
@Entity
@Table(name="tourpackageimages")
@NamedQuery(name="Tourpackageimage.findAll", query="SELECT t FROM Tourpackageimage t")
public class Tourpackageimage implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private long id;

	private String imageUrl;

	private int isDeleted;
	
	private int isMain;

	private Timestamp uploadedAt;

	//bi-directional many-to-one association to Tourpackage
	@JsonIgnore
	@ManyToOne
	@JoinColumn(name="tourPackageId")
	private Tourpackage tourpackage;

	public Tourpackageimage() {
	}

	public long getId() {
		return this.id;
	}

	public void setId(long id) {
		this.id = id;
	}

	public String getImageUrl() {
		return this.imageUrl;
	}

	public void setImageUrl(String imageUrl) {
		this.imageUrl = imageUrl;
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

	public Timestamp getUploadedAt() {
		return this.uploadedAt;
	}

	public void setUploadedAt(Timestamp uploadedAt) {
		this.uploadedAt = uploadedAt;
	}

	public Tourpackage getTourpackage() {
		return this.tourpackage;
	}

	public void setTourpackage(Tourpackage tourpackage) {
		this.tourpackage = tourpackage;
	}

	public int getIsMain() {
		// TODO Auto-generated method stub
		return this.isMain;
	}

}