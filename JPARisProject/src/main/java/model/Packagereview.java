package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import org.hibernate.annotations.CreationTimestamp;

import com.fasterxml.jackson.annotation.JsonIgnore;


/**
 * The persistent class for the packagereviews database table.
 * 
 */
@Entity
@Table(name="packagereviews")
@NamedQuery(name="Packagereview.findAll", query="SELECT p FROM Packagereview p")
public class Packagereview implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private long id;

	@Column(name = "createdAt", updatable = false)
    @CreationTimestamp
	private LocalDateTime  createdAt;

	private int isDeleted;

	private int rating;

	@Lob
	private String review;

	//bi-directional many-to-one association to Tourpackage
	@ManyToOne
	@JoinColumn(name="tourPackageId")
	@JsonIgnore
	private Tourpackage tourpackage;

	//bi-directional many-to-one association to User
	@ManyToOne
	@JoinColumn(name="userId")
	@JsonIgnore
	private User user;

	public Packagereview() {
	}

	public long getId() {
		return this.id;
	}

	public void setId(long id) {
		this.id = id;
	}

	public LocalDateTime getCreatedAt() {
		return this.createdAt;
	}

	public void setCreatedAt(LocalDateTime createdAt) {
		this.createdAt = createdAt;
	}

	public int getIsDeleted() {
		return this.isDeleted;
	}

	public void setIsDeleted(int isDeleted) {
		this.isDeleted = isDeleted;
	}

	public int getRating() {
		return this.rating;
	}

	public void setRating(int rating) {
		this.rating = rating;
	}

	public String getReview() {
		return this.review;
	}

	public void setReview(String review) {
		this.review = review;
	}

	public Tourpackage getTourpackage() {
		return this.tourpackage;
	}

	public void setTourpackage(Tourpackage tourpackage) {
		this.tourpackage = tourpackage;
	}

	public User getUser() {
		return this.user;
	}

	public void setUser(User user) {
		this.user = user;
	}

}