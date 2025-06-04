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
	public String createNewCategory(@RequestParam("name") String name, @RequestParam("description") String description, @RequestParam("imageCat") MultipartFile image, Model m, RedirectAttributes redirectAttributes) throws IOException {
	    //String name 		= category.getName();
	   // String description = category.getDescription();

	    if (name.isEmpty()) {
	   
	    	redirectAttributes.addFlashAttribute("errorMessageCat","Naziv kategorije je obavezan.");
	    	return "redirect:/tours/newTourPackage";
	    	//throw new InvalidParameterException("Naziv kategorije je obavezan.");
	    }

	    // PROVERA DA LI KATEGORIJA POSTOJI VEC
	    if (!cr.findByName(name).isEmpty()) {
	    	redirectAttributes.addFlashAttribute("errorMessageCat", "Već postoji ključ <strong>" + name + "</strong> u tabeli, molimo Vas izaberite drugi ključ za unos imena! ");
	     	return "redirect:/tours/newTourPackage";
	      //  throw new DuplicateKeyException("Dupliran je kljuc u tabeli, molimo Vas izaberite drugi kljuc za unos imena! ");
	    }

	    // Kreiranje putanje gde će se slika čuvati
        Path uploadPath = Paths.get(uploadDir);
        System.out.println(uploadPath);
        // Proverite da li direktorijum postoji, ako ne postoji kreirajte ga
        if (!Files.exists(uploadPath)) { 
        	System.out.println("TU SAM");
            Files.createDirectories(uploadPath);
        }
	    
        // Generisanje unikatnog naziva za fajl
        String fileName =  image.getOriginalFilename();

        // Putanja do fajla
        Path filePath = uploadPath.resolve(fileName);

        // Kreiranje fajla na određenoj putanji
        File fileToSave = filePath.toFile();

        System.out.println(filePath);
        try (FileOutputStream fos = new FileOutputStream(fileToSave)) {
            fos.write(image.getBytes());
        }

        // URL koji će biti sačuvan u bazi
        String imageUrl = "/risTourist/uploadImages/" + fileName;
        System.out.println( " IMAGE METHODE: " + imageUrl);
        
        Category category = new Category();
        category.setDescription(description);
        category.setImageUrl(imageUrl);
        category.setName(name);
        
	    Category newCategory = cr.save(category);
	    if (newCategory == null) {
	    	
	    	redirectAttributes.addFlashAttribute("errorMessageCat", "Neuspešno čuvanje kategorije " + name);
	    	return "redirect:/tours/newTourPackage";
	      //  throw new InvalidParameterException("Neuspešno čuvanje kategorije.");
	    } 
	    
	    // Ažuriramo model sa svim kategorijama
	    List<Category> categories = cr.findAll();
	  
	    m.addAttribute("categories", categories);
	    redirectAttributes.addFlashAttribute("successMessageCat", "Kategorija <strong> " + name + "</strong> je uspešno sačuvana.");
	    
	    return "redirect:/tours/newTourPackage";// Putanja do JSP stranice
	}
	

}
