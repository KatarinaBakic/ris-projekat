package com.example.demo.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.example.demo.dtos.CategoryDTO;
import com.example.demo.service.CategoryService;

@Controller
public class HomepageController {

	
	@Autowired
	CategoryService cs;
	
	@GetMapping("/")
	public String showCategoriesWithPackages(Model model) {
		List<CategoryDTO> categories = cs.getCategoriesWithPackages();
		System.out.println(categories.get(0).getImageUrl());
	    model.addAttribute("categories", categories);
	    
		return "index";
	}
}
