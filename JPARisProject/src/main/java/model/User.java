package model;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnore;


/**
 * The persistent class for the users database table.
 * 
 */
@Entity
@Table(name="users")
@NamedQuery(name="User.findAll", query="SELECT u FROM User u")
public class User implements Serializable {
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private long id;

	private Timestamp createdAt;

	private String email;

	private int isActive;

	private String password;

	private String role;

	private String username;
	
	private String firstName;

	private String lastName;

	//bi-directional many-to-one association to Favorite
	@JsonIgnore
	@OneToMany(mappedBy="user")
	private List<Favorite> favorites;

	//bi-directional many-to-one association to Friend
	@JsonIgnore
	@OneToMany(mappedBy="user1")
	private List<Friend> friends1;

	//bi-directional many-to-one association to Friend
	@JsonIgnore
	@OneToMany(mappedBy="user2")
	private List<Friend> friends2;

	//bi-directional many-to-one association to Message
	@JsonIgnore
	@OneToMany(mappedBy="user1")
	private List<Message> messages1;

	//bi-directional many-to-one association to Message
	@JsonIgnore
	@OneToMany(mappedBy="user2")
	private List<Message> messages2;

	//bi-directional many-to-one association to Packagereview
	@JsonIgnore
	@OneToMany(mappedBy="user")
	private List<Packagereview> packagereviews;

	//bi-directional many-to-one association to Tourpackage
	@JsonIgnore
	@OneToMany(mappedBy="user")
	private List<Tourpackage> tourpackages;

	public User() {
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

	public String getEmail() {
		return this.email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public int getIsActive() {
		return this.isActive;
	}

	public void setIsActive(int isActive) {
		this.isActive = isActive;
	}

	public String getPassword() {
		return this.password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getRole() {
		return this.role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public String getUsername() {
		return this.username;
	}

	public void setUsername(String username) {
		this.username = username;
	}
	
	public String getFirstName() {
		return firstName;
	}

	public void setFirstName(String firstName) {
		this.firstName = firstName;
	}

	public String getLastName() {
		return lastName;
	}

	public void setLastName(String lastName) {
		this.lastName = lastName;
	}

	public List<Favorite> getFavorites() {
		return this.favorites;
	}

	public void setFavorites(List<Favorite> favorites) {
		this.favorites = favorites;
	}

	public Favorite addFavorite(Favorite favorite) {
		getFavorites().add(favorite);
		favorite.setUser(this);

		return favorite;
	}

	public Favorite removeFavorite(Favorite favorite) {
		getFavorites().remove(favorite);
		favorite.setUser(null);

		return favorite;
	}

	public List<Friend> getFriends1() {
		return this.friends1;
	}

	public void setFriends1(List<Friend> friends1) {
		this.friends1 = friends1;
	}

	public Friend addFriends1(Friend friends1) {
		getFriends1().add(friends1);
		friends1.setUser1(this);

		return friends1;
	}

	public Friend removeFriends1(Friend friends1) {
		getFriends1().remove(friends1);
		friends1.setUser1(null);

		return friends1;
	}

	public List<Friend> getFriends2() {
		return this.friends2;
	}

	public void setFriends2(List<Friend> friends2) {
		this.friends2 = friends2;
	}

	public Friend addFriends2(Friend friends2) {
		getFriends2().add(friends2);
		friends2.setUser2(this);

		return friends2;
	}

	public Friend removeFriends2(Friend friends2) {
		getFriends2().remove(friends2);
		friends2.setUser2(null);

		return friends2;
	}

	public List<Message> getMessages1() {
		return this.messages1;
	}

	public void setMessages1(List<Message> messages1) {
		this.messages1 = messages1;
	}

	public Message addMessages1(Message messages1) {
		getMessages1().add(messages1);
		messages1.setUser1(this);

		return messages1;
	}

	public Message removeMessages1(Message messages1) {
		getMessages1().remove(messages1);
		messages1.setUser1(null);

		return messages1;
	}

	public List<Message> getMessages2() {
		return this.messages2;
	}

	public void setMessages2(List<Message> messages2) {
		this.messages2 = messages2;
	}

	public Message addMessages2(Message messages2) {
		getMessages2().add(messages2);
		messages2.setUser2(this);

		return messages2;
	}

	public Message removeMessages2(Message messages2) {
		getMessages2().remove(messages2);
		messages2.setUser2(null);

		return messages2;
	}

	public List<Packagereview> getPackagereviews() {
		return this.packagereviews;
	}

	public void setPackagereviews(List<Packagereview> packagereviews) {
		this.packagereviews = packagereviews;
	}

	public Packagereview addPackagereview(Packagereview packagereview) {
		getPackagereviews().add(packagereview);
		packagereview.setUser(this);

		return packagereview;
	}

	public Packagereview removePackagereview(Packagereview packagereview) {
		getPackagereviews().remove(packagereview);
		packagereview.setUser(null);

		return packagereview;
	}

	public List<Tourpackage> getTourpackages() {
		return this.tourpackages;
	}

	public void setTourpackages(List<Tourpackage> tourpackages) {
		this.tourpackages = tourpackages;
	}

	public Tourpackage addTourpackage(Tourpackage tourpackage) {
		getTourpackages().add(tourpackage);
		tourpackage.setUser(this);

		return tourpackage;
	}

	public Tourpackage removeTourpackage(Tourpackage tourpackage) {
		getTourpackages().remove(tourpackage);
		tourpackage.setUser(null);

		return tourpackage;
	}

}