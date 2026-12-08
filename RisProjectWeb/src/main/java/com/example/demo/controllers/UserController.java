package com.example.demo.controllers;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.jasper.tagplugins.jstl.core.ForEach;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.support.StaticApplicationContext;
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
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.dtos.TourPackageDTO;
import com.example.demo.repositories.TourPackageImageRepository;
import com.example.demo.service.CategoryService;
import com.example.demo.service.FavoriteService;
import com.example.demo.service.PackageReviewService;
import com.example.demo.service.TourPackageImageService;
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
	TourPackageImageService tpis;
	
	@Autowired
	FavoriteService fs;
	
	@Autowired
	PackageReviewService prs;

	@Autowired
	PackageReviewController prc;

	@Autowired
	private TourPackageImageRepository tourPackageImageRepository;
	
	private static String RESET_TOKEN_URL = "http://192.168.1.9:8080";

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
	public String createUser(@ModelAttribute("user") User user, RedirectAttributes redirectAttributes) {
		
		 try {
			 User createdUser = us.createUser(user);
			 redirectAttributes.addFlashAttribute("message", "Uspešno ste se registrovali!");
			 redirectAttributes.addFlashAttribute("user", createdUser);
 			 return "redirect:/users/login"; 
		 } catch (IllegalArgumentException ex) {
			 redirectAttributes.addAttribute("errorMessage", ex.getMessage());
		        return "registration";
		    }
	}

	@GetMapping("getUserByUsernameAndPassword")
	public User getUserByUsernameAndPassword(String username, String password) {
		return us.getUserByUsernameAndPassword(username, password);
	}

	@PostMapping("loginProcess")
	public String loginProcess(@ModelAttribute User user, HttpServletRequest request, Model model) {
		User existingUser = us.getUserByUsernameAndPassword(user.getUsername().trim(), user.getPassword().trim());
		
		if (existingUser != null) {
	
			request.getSession().removeAttribute("userId");
			request.getSession().removeAttribute("username");
			request.getSession().removeAttribute("user");

			request.getSession().setAttribute("userId", existingUser.getId());
			request.getSession().setAttribute("username", existingUser.getUsername());
			request.getSession().setAttribute("user", existingUser);
			
			return "redirect:/users/userPage";
		} else {
			model.addAttribute("errorMessage", "Neispravno korisničko ime ili lozinka!");
			return "login";
		}
	}

	@GetMapping("/userPage")
	public String showUserPage(@RequestParam(value = "categoryId", required = false) Long categoryId, 
			@RequestParam(value = "action", required = false) String action,
			HttpServletRequest request, Model model) {
		
		Long userId = (Long) request.getSession().getAttribute("userId");
		
		if (userId == null) {
			return "redirect:/users/login";
		}

		User user = (User) request.getSession().getAttribute("user");
		List<Category> categories = cs.findAllCategories();

		if(categoryId == null) {
			categoryId = (long) -1;
		}		
		if(action == null) {
			action = "active";
		}

		List<Tourpackage> tourPackages =  getDestinations(action, categoryId);
		
		request.getSession().setAttribute("categoryId", categoryId);
		request.getSession().setAttribute("action", action);
		
	    Map<Long, Double> avgRatings = prs.getAverageRatings();
	    List<Long> userFavoriteDestinations = fs.findByUser(user);
	    
	    
	    Map<Long, List<String>> imagesByTourPackage = tpis.getImagesByTourPackage();
	    
	    model.addAttribute("imagesByTourPackage", imagesByTourPackage);
		model.addAttribute("tourPackages", tourPackages);
		model.addAttribute("userFavoriteDestinations", userFavoriteDestinations);
		model.addAttribute("avgRatings", avgRatings);
		model.addAttribute("action", action);
		model.addAttribute("categories", categories);
		model.addAttribute("imagesByTourPackage", tpis.getImagesByTourPackage());
		
		return "/users/userPage";
	}
	
	public List<Tourpackage> getDestinations(String action, Long categoryId){
		List<Tourpackage> tourPackages = null;
		
		if (action != null && "deleted".equals(action)) {
	        if (categoryId != null && categoryId > 0) {
	            tourPackages = tps.getPackagesByCategory(categoryId, 1);
	        } else {
	            tourPackages = tps.getAllTourPackages(1);
	        }
	    } else { 
			if (categoryId != null && categoryId > 0) {
				tourPackages = tps.getPackagesByCategory(categoryId, -1);
			} else {
				tourPackages = tps.getAllTourPackages(-1); 
			}
	    }
		
		if (tourPackages != null) {
	        for (Tourpackage tp : tourPackages) {
	            if (tp.getTourpackageimages() != null) {
	                tp.getTourpackageimages().size();  // sa .size() primoravamo Hibernate da prosledi slike
	            }
	        }
	    }

		return tourPackages;
	}

	@GetMapping("/profile")
	public String showProfilePage(Model model, @RequestParam("edit") Boolean edit, HttpServletRequest request) {

		User user = (User) request.getSession().getAttribute("user");
		if (user == null) {
			return "redirect:/users/login";
		}

		Long categoryId = (Long) request.getSession().getAttribute("categoryId");
		List<Tourpackage> tourPackages = getDestinations("active", categoryId);
		Boolean showEditForm = false;
		if (edit != null && edit) {
			showEditForm = true;
		}
		
		model.addAttribute("tourPackages", tourPackages);
		model.addAttribute("userFavoriteDestinations", fs.findByUser(user));
		model.addAttribute("showEditForm", showEditForm);
		model.addAttribute("imagesByTourPackage", tpis.getImagesByTourPackage());
		
		return "/users/userPage";
	}

	@PostMapping("/updateProfile")
	public String updateProfile(@ModelAttribute User editUser, @RequestParam("password") String password,
			@RequestParam("password2") String password2, HttpServletRequest request, Model model) {
		User user = (User) request.getSession().getAttribute("user");
		
		if (user == null) {
			return "redirect:/users/login";
		}

		String message = "";
		String errorMessage = "";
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
				errorMessage = "Username i email vec postoji. Molimo Vas pokusajte ponovo!";
				flag = false;
			}
		}
		
		String passwordError = us.validatePasswordChange(password, password2, user);
	    if (passwordError != null) {
	        errorMessage = passwordError;
	        flag = false;
	    }

		if (flag) {
			User updatedUser = us.updateUser(user);
			request.getSession().setAttribute("user", updatedUser);
			model.addAttribute("user", updatedUser);
		} 
		
		Long categoryId = (Long) request.getSession().getAttribute("categoryId");
		String action = (String) request.getSession().getAttribute("action");
		if (action == null) {
		    action = "active";
		}

		request.getSession().setAttribute("categoryId", categoryId);
		request.getSession().setAttribute("action", action);

		List<Tourpackage> tourPackages = getDestinations(action, categoryId);
		List<Category> categories = cs.findAllCategories();
		
		if(errorMessage == "") {
			message = "Uspesno su sacuvane informacije o korisniku.";
		}

		model.addAttribute("tourPackages", tourPackages);
		model.addAttribute("message", message);
		model.addAttribute("errorMessage", errorMessage);
		model.addAttribute("flag", flag);
		model.addAttribute("userFavoriteDestinations", fs.findByUser(user));
		model.addAttribute("imagesByTourPackage", tpis.getImagesByTourPackage());
		model.addAttribute("categories", categories);

		return "/users/userPage"; 
	}

	@GetMapping("/tourPackageDetails")
	@ResponseBody
	public TourPackageDTO getTourPackageDetails(@RequestParam("packageTourId") Integer packageTourId) {

		Tourpackage tourPackage = tps.getTourPackageById(packageTourId);
		TourPackageDTO dtoResponse = new TourPackageDTO();
		dtoResponse.setId(packageTourId);
		dtoResponse.setTitle(tourPackage.getTitle());
		dtoResponse.setDescription(tourPackage.getDescription());
		dtoResponse.setPrice(tourPackage.getPrice());

		return dtoResponse; 
	}

	@PostMapping("/addDestinationToFavorites")
	public String addToFavorites(@RequestParam("destinationId") Long destinationId, HttpServletRequest request,
			Model model) {

		User user = (User) request.getSession().getAttribute("user");
		if (user != null) {
			
			Favorite added = fs.addDestinationToFavorites(user, destinationId);
			if (added != null) {
				Long categoryId = (Long) request.getSession().getAttribute("categoryId");

				List<Tourpackage> tourPackages = getDestinations("active", categoryId);
				model.addAttribute("tourPackages", tourPackages);
				model.addAttribute("categoryId", categoryId);
				model.addAttribute("userFavoriteDestinations", fs.findByUser(user));
				model.addAttribute("imagesByTourPackage", tpis.getImagesByTourPackage());
				
				return "/users/userPage";
			} else {
				return "redirect:/error"; 
			}
		} else {
			return "redirect:/login"; 
		}
	}

	@PostMapping("/userPage")
	public String addReviewUserPage(@RequestParam("ptId") Long tourPackageId,
			@RequestParam(value = "rating", defaultValue = "0") int rating, @RequestParam("review") String reviewText,
			HttpServletRequest request, RedirectAttributes redirectAttributes, Model model) {

		User user = (User) request.getSession().getAttribute("user");
		if (user == null) {
			return "redirect:/login";
		}
		
		prc.addReview(tourPackageId, rating, reviewText, user, request, model);
		return "/users/userPage";
	}
	
	@GetMapping("/forgotPassword")
	public String showForgotPasswordForm() {
	    return "forgotPassword";
	}

	@PostMapping("/forgotPassword")
	public String handleForgotPassword(@RequestParam("email") String email, HttpServletRequest request, Model model) {
	    String appUrl = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + request.getContextPath();
	    boolean sent = us.sendPasswordResetLink(email, appUrl);
	    if (sent) {
	        model.addAttribute("message", "Link za reset lozinke je poslat na Vaš email.");
	    } else {
	        model.addAttribute("errormessage", "Email nije registrovan ili došlo je do greške.");
	    }
	    return "forgotPassword";
	}

	@GetMapping("/resetPassword")
	public String showResetPasswordForm(@RequestParam("token") String token, Model model) {
	    User user = us.validatePasswordResetToken(token);
	    if (user == null) {
	        model.addAttribute("errormessage", "Nevažeći ili istekao token.");
	        return "error";
	    }
	    model.addAttribute("token", token);
	    return "resetPassword";
	}

	@PostMapping("/resetPassword")
	public String handleResetPassword(@RequestParam("token") String token,
	                                  @RequestParam("password") String password,
	                                  Model model) {
	    User user = us.validatePasswordResetToken(token);
	    if (user == null) {
	        model.addAttribute("errormessage", "Nevažeći ili istekao token.");
	        return "error";
	    }
	    
	    if (password == null || password.length() < 8) {
	        model.addAttribute("token", token); // ponovo saljemo token da bi forma i dalje radila
	        model.addAttribute("errormessage", "Lozinka mora imati najmanje 8 karaktera.");
	        return "resetPassword"; 
	    }
	    
	    us.updatePassword(user, password);
	    model.addAttribute("message", "Lozinka je uspešno promenjena.");
	    return "login";
	}

	/* ANDROID*/
	
	@PostMapping("api/login")
	@ResponseBody 
	public ResponseEntity<String> loginApi(@RequestBody User loginUser) {
	    System.out.println("Android pokušava login za: " + loginUser.getUsername());
	    
	    User existingUser = us.getUserByUsernameAndPassword(
	        loginUser.getUsername().trim(), 
	        loginUser.getPassword().trim()
	    );
	    
	    if (existingUser != null) {
	        // Ovde bi u pravoj aplikaciji generisala JWT token, 
	        // ali za test šaljemo samo potvrdu
	        return ResponseEntity.ok(String.valueOf(existingUser.getId()));
	    } else {
	        return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
	                             .body("Pogresno korisnicko ime ili lozinka");
	    }
	}
	
	@GetMapping("/api/tourPackages")
	@ResponseBody
	public List<Tourpackage> getTourPackagesApi(
	        @RequestParam(value = "action", required = false, defaultValue = "active") String action,
	        @RequestParam(value = "categoryId", required = false, defaultValue = "-1") Long categoryId) {
	    
	    return getDestinations(action, categoryId);
	}

	@GetMapping("api/details/{id}")
	@ResponseBody
	public ResponseEntity<User> getUserDetailsApi(@PathVariable Long id) {
	    System.out.println("Android traži detalje za ID: " + id);
	    User user = us.getUserById(id); // Koristimo tvoj UserService
	    if (user != null) {
	        return new ResponseEntity<>(user, HttpStatus.OK);
	    } else {
	        return new ResponseEntity<>(HttpStatus.NOT_FOUND);
	    }
	}
	
	@PostMapping("/api/updateProfile/{id}")
	@ResponseBody
	public ResponseEntity<?> updateProfileApi(@PathVariable("id") Long id, 
	                                          @RequestBody User editUser,
	                                          @RequestParam(value = "password", required = false) String password,
	                                          @RequestParam(value = "password2", required = false) String password2) {
	    
	    User user = us.getUserById(id);
	    if (user == null) return ResponseEntity.status(404).body("Korisnik nije pronađen.");

	    
	    if (editUser.getFirstName() != null) {
			user.setFirstName(editUser.getFirstName());
		}

		if (editUser.getLastName() != null) {
			user.setLastName(editUser.getLastName());
		}

		if (editUser.getEmail() != null && !editUser.getEmail().contains(user.getEmail())) {
			if (us.findUserByEmailAndUsername(editUser.getEmail(), editUser.getUsername()) == null) {
				user.setEmail(editUser.getEmail());
			} else {
				String passwordErrorMessage = "Username i email vec postoji. Molimo Vas pokusajte ponovo!";
				return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(passwordErrorMessage);
			}
		}
	    
	    user.setFirstName(editUser.getFirstName());
	    user.setLastName(editUser.getLastName());
	    user.setEmail(editUser.getEmail());
	    
	    if (password != null && !password.isEmpty()) {
	        String passwordError = us.validatePasswordChange(password, password2, user);
	        System.out.println(passwordError);
	        if (passwordError != null) {
	           
	            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(passwordError);
	        }
	        user.setPassword(password); 
	    }

	    try {
	    	
	        User updatedUser = us.updateUser(user);
	        return ResponseEntity.ok(updatedUser);
	    } catch (Exception e) {
	        return ResponseEntity.status(500).body("Greška pri čuvanju.");
	    }
	}
	
	@PostMapping("/api/forgotPassword") 
	@ResponseBody 
	public ResponseEntity<?> handleForgotPasswordApi(@RequestParam("email") String email, HttpServletRequest request) {
	   
	   // String appUrl = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + request.getContextPath();
	    String appUrl = RESET_TOKEN_URL + request.getContextPath();
	    boolean sent  = us.sendPasswordResetLink(email, appUrl);
	    
	    if (sent) {
	        return ResponseEntity.ok().body(Map.of("message", "Link poslat"));
	    } else {
	        return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Korisnik nije nađen"));
	    }
	}
}
