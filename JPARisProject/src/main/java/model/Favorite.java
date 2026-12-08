package model;

import java.io.Serializable;
import jakarta.persistence.*;

import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

import java.sql.Timestamp;

import com.fasterxml.jackson.annotation.JsonIgnore;



/**
 * The persistent class for the favorites database table.
 * 
 */
@Entity
@Table(name="favorites")
@NamedQuery(name="Favorite.findAll", query="SELECT f FROM Favorite f")
public class Favorite implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	   
	private long id;

	private Timestamp addedAt;

	@Column(name="isDeleted")
	private int isDeleted;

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
	
	public Favorite() {
	}

	public long getId() {
		return this.id;
	}

	public void setId(long id) {
		this.id = id;
	}

	public Timestamp getAddedAt() {
		return this.addedAt;
	}

	public void setAddedAt(Timestamp addedAt) {
		this.addedAt = addedAt;
	}

	public int getIsDeleted() {
		return this.isDeleted;
	}

	public void setIsDeleted(int isDeleted) {
		this.isDeleted = isDeleted;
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