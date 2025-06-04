package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;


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

	private Timestamp uploadedAt;

	//bi-directional many-to-one association to Tourpackage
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

}