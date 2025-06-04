package com.example.demo.controllers;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.repository.query.Param;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.example.demo.dtos.TourPackageDTO;
import com.example.demo.repositories.TourPackageImageRepository;
import com.example.demo.service.CategoryService;
import com.example.demo.service.FavoriteService;
import com.example.demo.service.TourPackageService;
import com.example.demo.service.UserService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import model.Category;
import model.Favorite;
import model.Tourpackage;
import model.Tourpackageimage;
import model.User;

@Controller
@RequestMapping("/users/")
public class UserController {

	@Autowired
	UserService us;

	@Autowired
	CategoryService cs;

	@Autowired
	TourPackageService tps;

	@Autowired
	FavoriteService fs;

	@Autowired
	PackageReviewController prc;

	@Autowired
	private TourPackageImageRepository tourPackageImageRepository;

	@GetMapping("login")
	public String login() {
		return "login";
	}

	@GetMapping("getUsers")
	public List<User> getAllUsers() {
		return us.getUsers();
	}

	@GetMapping("registration")
	public String register() {
		return "registration";
	}

	@PostMapping("createUser")
	public String createUser(@ModelAttribute User user, Model model) {
		User createdUser = us.createUser(user);
		model.addAttribute("user", createdUser);
		return "redirect:/users/login"; // Preusmeri na login stranicu nakon registracije
	}

	@GetMapping("getUserByUsernameAndPassword")
	public User getUserByUsernameAndPassword(String username, String password) {
		return us.getUserByUsernameAndPassword(username, password);
	}

	@PostMapping("loginProcess")
	public String loginProcess(@ModelAttribute User user, HttpServletRequest request, Model model) {
		User existingUser = us.getUserByUsernameAndPassword(user.getUsername().trim(), user.getPassword().trim());
		
		if (existingUser != null) {

			// Uklanjanje prethodnih atributa iz sesije
			request.getSession().removeAttribute("userId");
			request.getSession().removeAttribute("username");
			request.getSession().removeAttribute("user");

			// Postavljanje novih atributa u sesiju
			request.getSession().setAttribute("userId", existingUser.getId());
			request.getSession().setAttribute("username", existingUser.getUsername());

			// Preusmeri korisnika na početnu stranicu 
			request.getSession().setAttribute("user", existingUser);
			System.out.println("OVDE JE");
			return "redirect:/users/userPage";
		} else {
			System.out.println("LALALLALA");
			// Ako login ne uspe, vraća na login stranicu s porukom o grešci
			model.addAttribute("errorMessage", "Invalid username or password!");

			return "login";
		}
	}

	@GetMapping("/userPage")
	public String showUserPage(@RequestParam(value = "categoryId", required = false) Long categoryId,
			HttpServletRequest request, Model model) {
		System.out.println(categoryId);
		System.out.println("USER PAGE");
		// Dohvatanje userId-a iz sesije
		Long userId = (Long) request.getSession().getAttribute("userId");
		System.out.println("USERRR: " + userId);
		if (userId == null) {
			return "redirect:/users/login";
		}

		User user = (User) request.getSession().getAttribute("user");
//		System.out.println(user.getEmail());
		List<Category> categories = cs.findAllCategories();

		List<Tourpackage> tourPackages;
		if (categoryId != null && categoryId > 0) {
			tourPackages = tps.getPackagesByCategory(categoryId);
		} else {
			tourPackages = tps.getAllTourPackages();
		}
		request.getSession().setAttribute("categoryId", categoryId);

		List<Long> userFavoriteDestinations = fs.findByUser(user);

		//Map<Long, String> mainImages = new HashMap<>();
		/*for (Tourpackage tourPackage : tourPackages) {
			List<Tourpackageimage> images = tourPackageImageRepository.findByTourPackageId(tourPackage.getId());
			
			System.out.println(tourPackage.getTitle());
			
			String mainImage = images.stream()
									 .findFirst()
									 .map(image -> image.getImageUrl())
									 .orElse("/uploadImages/defaultUrl.jpg");
			
			System.out.println(tourPackage.getTourpackageimages());
			mainImages.put(tourPackage.getId(), mainImage);
		}*/

		//model.addAttribute("user", user);
//		model.addAttribute("categories", categories);
		request.getSession().setAttribute("categories", categories);
		model.addAttribute("tourPackages", tourPackages);
		//model.addAttribute("categoryId", categoryId);
		model.addAttribute("userFavoriteDestinations", userFavoriteDestinations);
		//model.addAttribute("mainImages", mainImages); // Dodavanje glavnih slika

		return "/users/userPage";
	}
	/*
	 * @PostMapping("/userPageCategory") public String
	 * showUserPageCategory(@RequestParam(value = "categoryId", required = false)
	 * Long categoryId, HttpServletRequest request, Model model) {
	 * 
	 * Long userId = (Long) request.getSession().getAttribute("userId"); if (userId
	 * == null) { return "redirect:/users/login"; } User user =
	 * us.getUserById(userId); System.out.println("CAT ID: " + categoryId);
	 * List<Category> categories = cs.findAllCategories();
	 * 
	 * List<Tourpackage> tourPackages; if (categoryId != null && categoryId > 0) {
	 * tourPackages = tps.getPackagesByCategory(categoryId); } else { tourPackages =
	 * tps.getAllTourPackages(); }
	 * 
	 * model.addAttribute("user", user); model.addAttribute("categories",
	 * categories); model.addAttribute("tourPackages", tourPackages); return
	 * "/users/userPage"; }
	 */

	// GET metoda za prikazivanje korisničkog profila
	@GetMapping("/profile")
	public String showProfilePage(Model model, @RequestParam("edit") Boolean edit, HttpServletRequest request) {

		User user = (User) request.getSession().getAttribute("user");
		if (user == null) {
			return "redirect:/users/login";
		}

		Long categoryId = (Long) request.getSession().getAttribute("categoryId");
		
		List<Tourpackage> tourPackages;
		if (categoryId != null && categoryId > 0) {
			tourPackages = tps.getPackagesByCategory(categoryId);
		} else {
			tourPackages = tps.getAllTourPackages();
		}

		model.addAttribute("tourPackages", tourPackages);
		model.addAttribute("userFavoriteDestinations", fs.findByUser(user));
		// Postavite atribut koji će kontrolisati prikazivanje forme

		Boolean showEditForm = false;
		if (edit != null && edit) {
			showEditForm = true;
		}

		model.addAttribute("showEditForm", showEditForm);

		return "/users/userPage";
	}

	// Obrada podataka sa forme
	@PostMapping("/updateProfile")
	public String updateProfile(@ModelAttribute User editUser, @RequestParam("password") String password,
			@RequestParam("password2") String password2, HttpServletRequest request, Model model) {
		User user = (User) request.getSession().getAttribute("user");

		if (user == null) {
			return "redirect:/users/login";
		}

		String message = "Uspesno su sacuvane informacije o korisniku.";
		boolean flag = true;

		if (editUser.getFirstName() != null) {
			user.setFirstName(editUser.getFirstName());
		}

		if (editUser.getLastName() != null) {
			user.setLastName(editUser.getLastName());
		}

		// proveriti da li postoji u bazi vec korisnik sa imenom i adresom kao i za
		// registraciju kada radimo -> shodno tome pusiti izmene ili prijaviti gresku
		if (editUser.getEmail() != null && !editUser.getEmail().contains(user.getEmail())) {
			if (us.findUserByEmailAndUsername(editUser.getEmail(), editUser.getUsername()) == null) {
				user.setEmail(editUser.getEmail());
			} else {
				message = "Username i email vec postoji. Molimo Vas pokusajte ponovo!";
				flag = false;
			}
		}

		// proveriti da li se sifre poklapaju ukoliko se menja! ukoliko je ukucana
		// jedna, druga ne ili se ne poklapa => prijaviti gresku
		if (password != null && !password.isEmpty() && password2 != null && !password2.isEmpty()) {
			if (password2.equals(password)) {
				user.setPassword(password);
			} else {
				message = "Sifre se ne poklapaju! Molimo Vas pokusajte ponovo!";
				flag = false;
			}
		}

		if (flag) {
			User updatedUser = us.updateUser(user);
			request.getSession().removeAttribute("user");
			request.getSession().setAttribute("user", updatedUser);
		}

		Long categoryId = (Long) request.getSession().getAttribute("categoryId");

		List<Tourpackage> tourPackages;
		if (categoryId != null && categoryId > 0) {
			tourPackages = tps.getPackagesByCategory(categoryId);
		} else {
			tourPackages = tps.getAllTourPackages();
		}

		model.addAttribute("tourPackages", tourPackages);
		model.addAttribute("editedMessage", message);
		model.addAttribute("flag", flag);
		model.addAttribute("userFavoriteDestinations", fs.findByUser(user));

		return "/users/userPage"; // Nakon što su podaci uspešno sačuvani, poslati korisnika na njegov profil
	}

	@GetMapping("/tourPackageDetails")
	@ResponseBody
	public TourPackageDTO getTourPackageDetails(@RequestParam("packageTourId") Integer packageTourId) {

		// Dohvatite detalje o aranžmanu na osnovu ID-a
		Tourpackage tourPackage = tps.getTourPackageById(packageTourId);

		TourPackageDTO dtoResponse = new TourPackageDTO();

		dtoResponse.setId(packageTourId);
		dtoResponse.setTitle(tourPackage.getTitle());
		dtoResponse.setDescription(tourPackage.getDescription());
		dtoResponse.setPrice(tourPackage.getPrice());

		//System.out.println(dtoResponse.toString());
		return dtoResponse; // Spring će automatski pretvoriti ovo u JSON
	}

	@PostMapping("/addDestinationToFavorites")
	public String addToFavorites(@RequestParam("destinationId") Long destinationId, HttpServletRequest request,
			Model model) {

		User user = (User) request.getSession().getAttribute("user");
		
		if (user != null) {
			// Pozivanje servisa za dodavanje destinacije u omiljene
			Favorite added = fs.addDestinationToFavorites(user, destinationId);
			if (added != null) {
				Long categoryId = (Long) request.getSession().getAttribute("categoryId");

				List<Tourpackage> tourPackages;
				if (categoryId != null && categoryId > 0) {
					tourPackages = tps.getPackagesByCategory(categoryId);
				} else {
					tourPackages = tps.getAllTourPackages();
				}

				//model.addAttribute("user", us.getUserById(userId));
				//model.addAttribute("categories", cs.findAllCategories());
				model.addAttribute("tourPackages", tourPackages);
				model.addAttribute("categoryId", categoryId);
				model.addAttribute("userFavoriteDestinations", fs.findByUser(user));

				return "/users/userPage"; // Preusmeravanje na stranicu sa omiljenim destinacijama
			} else {
				return "redirect:/error"; // Ako postoji greška
			}
		} else {
			return "redirect:/login"; // Ako korisnik nije prijavljen
		}
	}

	@PostMapping("/userPage")
	public String addReviewUserPage(@RequestParam("ptId") Long tourPackageId,
			@RequestParam(value = "rating", defaultValue = "0") int rating, @RequestParam("review") String reviewText,
			HttpServletRequest request, Model model) {

		User user = (User) request.getSession().getAttribute("user");

		if (user == null) {
			return "redirect:/login";
		}

		prc.addReview(tourPackageId, rating, reviewText, user, request, model);

		return "/users/userPage";
	}

}
