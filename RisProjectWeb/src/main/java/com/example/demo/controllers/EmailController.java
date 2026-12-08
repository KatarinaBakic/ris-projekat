package com.example.demo.controllers;

import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.ObjectError;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.example.demo.dtos.EmailDTO;
import com.example.demo.exceptions.EmailNotSentException;
import com.example.demo.repositories.UserRepository;
import com.example.demo.service.EmailService;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import model.User;

@RestController
@RequestMapping("/api/email/")
public class EmailController {

	@Autowired
	EmailService service;

	@Autowired
	UserRepository ur;

	@PostMapping("send")
	public boolean sendIzvestaj(@RequestBody EmailDTO email, Integer flagFunction, Long idCategory, Long userId)
			throws Exception {
		if (email.getTo() == null || email.getTo().isEmpty()) {
			throw new IllegalArgumentException("Email primaoca je obavezan");
		}
		return service.slanjeMejla(email, flagFunction, idCategory, userId);
	}

	@GetMapping("reportForReviews/{userId}")
	public ResponseEntity<String> getReportForReviews(
			@RequestParam(value = "idCategory", defaultValue = "-1") Long idCategory,
			@PathVariable("userId") Long userId, HttpServletResponse response, Model m) throws Exception {

		if (ur.findById(userId).isEmpty()) {
			return ResponseEntity.status(HttpStatus.NOT_FOUND).body("Korisnik ne postoji");
		}

		User user = ur.findById(userId).get();

		EmailDTO emailDTO = new EmailDTO();
		emailDTO.setTo(user.getEmail());
		emailDTO.setNaslov("reviewsForTours.pdf");
		emailDTO.setText("U prilogu je izvestaj o recenzijama za izabrane destinacije.");
		emailDTO.setFrom("katarina.bakic.jovic@gmail.com");
		emailDTO.setSubject("Izvestaj reviewsForTours.pdf");

		boolean sent = sendIzvestaj(emailDTO, 1, idCategory, userId);
		if (sent)
			return ResponseEntity.ok("Email je poslat");
		else
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Neuspelo slanje mejla");

	}

	@GetMapping("favoriteDestinations/{userId}")
	public ResponseEntity<String> getFavoriteDestinationsReport(@RequestParam(value = "idCategory", defaultValue = "-1") Long idCategory,
			@PathVariable("userId") Long userId, HttpServletResponse response, Model m) throws Exception {

		if (ur.findById(userId).isEmpty()) {
			return ResponseEntity.status(HttpStatus.NOT_FOUND).body("Korisnik ne postoji");
		}

		User user = ur.findById(userId).get();

		EmailDTO emailDTO = new EmailDTO();
		emailDTO.setTo(user.getEmail());
		emailDTO.setNaslov("favoriteDestinations.pdf");
		emailDTO.setText("U prilogu je izvestaj o Vasim omiljenim destinacijama.");
		emailDTO.setFrom("katarina.bakic.jovic@gmail.com");
		emailDTO.setSubject("Izvestaj favoriteDestinations.pdf");

		boolean sent = sendIzvestaj(emailDTO, 2, idCategory, userId);
		if (sent)
			return ResponseEntity.ok("Email je poslat");
		else
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Neuspelo slanje mejla");
	}

	@GetMapping("tourPackagesDetails/{userId}")
	public ResponseEntity<String> getTourPackagesDetailsReport(@PathVariable("userId") Long userId,
			@RequestParam(value = "idCategory", defaultValue = "-1") Long idCategory, HttpServletResponse response,
			Model m) throws Exception {

		if (ur.findById(userId).isEmpty()) {
			return ResponseEntity.status(HttpStatus.NOT_FOUND).body("Korisnik ne postoji");
		}

		User user = ur.findById(userId).get();

		EmailDTO emailDTO = new EmailDTO();
		emailDTO.setTo(user.getEmail());
		emailDTO.setNaslov("tourPackagesDetails.pdf");
		emailDTO.setText("U prilogu je izvestaj o ponudjenim destinacijama.");
		emailDTO.setFrom("katarina.bakic.jovic@gmail.com");
		emailDTO.setSubject("Izvestaj tourPackagesDetails.pdf");

		boolean sent = sendIzvestaj(emailDTO, 3, idCategory, userId);
		if (sent)
			return ResponseEntity.ok("Email je poslat");
		else
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Neuspelo slanje mejla");
	}
}
