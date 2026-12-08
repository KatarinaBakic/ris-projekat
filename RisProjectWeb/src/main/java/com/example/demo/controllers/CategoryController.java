package com.example.demo.controllers;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.security.InvalidParameterException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.hibernate.procedure.ParameterMisuseException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.dtos.CategoryDTO;
import com.example.demo.repositories.CategoryRepository;
import com.example.demo.service.CategoryService;

import model.Category;

@Controller
@RequestMapping("/categories")
public class CategoryController {

	@Autowired
	CategoryRepository cr;

	@Autowired
	CategoryService cs;

	@GetMapping("/new")
	public String getNewCategoryPage() {
		return "newCategory";
	}

	@Value("${upload.dir}")
	private String uploadDir;

	@PostMapping("/add")
	public String createNewCategory(@RequestParam("name") String name, @RequestParam("description") String description,
			@RequestParam("imageCat") MultipartFile image, Model m, RedirectAttributes redirectAttributes)
			throws IOException {

		if (name.isEmpty()) {
			redirectAttributes.addFlashAttribute("errorMessageCat", "Naziv kategorije je obavezan.");
			return "redirect:/tours/newTourPackage";
		}

		if (!cr.findByName(name).isEmpty()) {
			redirectAttributes.addFlashAttribute("errorMessageCat", "Već postoji ključ <strong>" + name
					+ "</strong> u tabeli, molimo Vas izaberite drugi ključ za unos imena! ");
			return "redirect:/tours/newTourPackage";
		}

		String imageUrl = "";
        if(image != null && !image.isEmpty()) {
			imageUrl = getImageUrl(image);
        }
        
		Category category = new Category();
		category.setDescription(description);
		category.setImageUrl(imageUrl);
		category.setName(name);

		Category newCategory = cr.save(category);
		if (newCategory == null) {

			redirectAttributes.addFlashAttribute("errorMessageCat", "Neuspešno čuvanje kategorije " + name);
			return "redirect:/tours/newTourPackage";
		}

		List<Category> categories = cr.findAll();

		m.addAttribute("categories", categories);
		redirectAttributes.addFlashAttribute("successMessageCat",
				"Kategorija <strong> " + name + "</strong> je uspešno sačuvana.");

		return "redirect:/tours/newTourPackage";
	}

	@PostMapping("/edit")
	public String editCategory(@RequestParam("categoryId") Long categoryId,
	                           @RequestParam("name") String name,
	                           @RequestParam("description") String description,
	                           @RequestParam(value = "imageUrl", required = false) MultipartFile imageUrl,
	                           
	                           RedirectAttributes redirectAttributes) {
	    try {
	        Category category = cs.findById(categoryId);
	        
	        if (category != null) {
	            category.setName(name);
	            category.setDescription(description);
	            
	            if(imageUrl != null && !imageUrl.isEmpty()) {
		            String newImage = getImageUrl(imageUrl);
		            category.setImageUrl(newImage);
		            System.out.println("IMAGE URL:" + newImage);
	            }
	           
	            cr.save(category);
	            redirectAttributes.addFlashAttribute("successMessage", "Kategorija je uspešno izmenjena.");
	        } else {
	            redirectAttributes.addFlashAttribute("errorMessage", "Kategorija nije pronađena.");
	        }
	    } catch (Exception e) {
	        redirectAttributes.addFlashAttribute("errorMessage", "Došlo je do greške pri izmeni kategorije.");
	        e.printStackTrace();
	    }
	    return "redirect:/tours/availableDestinations";
	}
	
	@PostMapping("/delete")
	public String deleteCategory(@RequestParam("id") Long categoryId, RedirectAttributes redirectAttributes) {
	    try {
	    	
	        boolean deleted = cs.deleteCategoryAndDestinations(categoryId);

	        if (deleted) {
	            redirectAttributes.addFlashAttribute("successMessage", "Kategorija i svi aranžmani u njoj su uspešno obrisani.");
	        } else {
	            redirectAttributes.addFlashAttribute("errorMessage", "Kategorija nije pronađena.");
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	        redirectAttributes.addFlashAttribute("errorMessage", "Došlo je do greške prilikom brisanja kategorije.");
	    }

	    return "redirect:/tours/availableDestinations";
	}


	public String getImageUrl(MultipartFile image) throws IOException {
		
		
		Path uploadPath = Paths.get(uploadDir);
		if (!Files.exists(uploadPath)) {
			Files.createDirectories(uploadPath);
		}

		String fileName = image.getOriginalFilename();
		Path filePath = uploadPath.resolve(fileName);
		File fileToSave = filePath.toFile();

		try (FileOutputStream fos = new FileOutputStream(fileToSave)) {
			fos.write(image.getBytes());
		}
		String imageUrl = "/risTourist/uploadImages/" + fileName;
		
		return imageUrl;
	}
	
	//APP:
	
	@PostMapping("/api/add")
	@ResponseBody
	public ResponseEntity<?> addCategoryApi(
	        @RequestParam("name") String name,
	        @RequestParam("description") String description,
	        @RequestParam(value = "imageCat", required = false) MultipartFile image) {
	    
	    try {
	        Category category = new Category();
	        category.setName(name);
	        category.setDescription(description);
	        
	        String fileName = image.getOriginalFilename();
	        Path uploadPath = Paths.get(uploadDir);
	        if (!Files.exists(uploadPath)) {
	            Files.createDirectories(uploadPath);
	        }
	        Path filePath = uploadPath.resolve(fileName);
	        Files.write(filePath, image.getBytes());
	        
	        String imageUrl = "/risTourist/uploadImages/" + fileName;		//TODO: PROVERITI
	        category.setImageUrl(imageUrl);
	        
	        if (image != null && !image.isEmpty()) {
	            category.setImageUrl(getImageUrl(image)); 
	        }

	        Category saved = cr.save(category);
	        return ResponseEntity.ok(saved);
	    } catch (Exception e) {
	        return ResponseEntity.badRequest().body("Greška: " + e.getMessage());
	    }
	}
}
