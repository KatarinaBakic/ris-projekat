package com.example.demo.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.example.demo.dtos.CategoryDTO;
import com.example.demo.service.CategoryService;

import model.Category;

@Controller
public class HomepageController {

	
	@Autowired
	CategoryService cs;
	
	@GetMapping("/")
	public String showCategoriesWithPackages(Model model) {
		List<CategoryDTO> categories = cs.getCategoriesWithPackages();
	    model.addAttribute("categories", categories);	   
		return "index";
	}
	
	@ResponseBody
	@GetMapping("/categories")
    public List<Category> getAllCategories() {
		System.out.println("TU SAM KAT" + cs.findAllCategories().size());
        return cs.findAllCategories(); 
    }
}
