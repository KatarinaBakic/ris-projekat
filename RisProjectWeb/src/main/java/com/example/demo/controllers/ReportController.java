package com.example.demo.controllers;

import java.io.IOException;
import java.io.OutputStream;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.exceptions.EmptyReportException;
import com.example.demo.exceptions.ReportException;
import com.example.demo.service.ReportService;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.websocket.server.PathParam;
import net.sf.jasperreports.engine.JRException;
import net.sf.jasperreports.engine.JasperExportManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperReport;

@Controller
@RequestMapping("/reports/")
public class ReportController {

	@Autowired
	ReportService rs;
	
	@GetMapping("reportForReviews/{userId}")
	public ResponseEntity<?> getIzvestaj(@RequestParam(value = "idCategory", defaultValue="-1") Long idCategory, @PathVariable("userId") Long userId, HttpServletResponse response, Model m){
		try {
			
			byte[] izvestajBytes = createReportForReviewsPdf(idCategory);
			HttpHeaders headers = new HttpHeaders();
			headers.setContentType(MediaType.parseMediaType("application/pdf"));
			headers.setContentDispositionFormData("attachment", "reviewsForTours.pdf");
			return ResponseEntity.ok().headers(headers).body(izvestajBytes);
		}  catch (JRException | IOException e) {
			throw new ReportException("Greška prilikom generisanja izveštaja. ", e.getMessage());
		} 		
	}
	
	@GetMapping("favoriteDestinations/{userId}")
	public ResponseEntity<?> getFavoriteDestinationsReport(@PathVariable("userId") Long userId, @RequestParam(value = "idCategory", defaultValue = "-1") Long idCategory,  HttpServletResponse response, Model m) {
		
		try {
			byte[] izvestajBytes = JasperExportManager.exportReportToPdf(rs.createFavoriteDestinationsReport(idCategory, userId));
			
			HttpHeaders headers = new HttpHeaders();
			headers.setContentType(MediaType.parseMediaType("application/pdf"));
			headers.setContentDispositionFormData("attachment", "favoriteDestinations.pdf");
			return ResponseEntity.ok().headers(headers).body(izvestajBytes);
			
		} catch (JRException | IOException e) {
			throw new ReportException("Greška prilikom generisanja izveštaja. ", e.getMessage());
		} 	
		
	}
	
	@GetMapping("tourPackagesDetails/{userId}")
	public ResponseEntity<?> getTourPackagesDetailsReport(@PathVariable("userId") Long userId, @RequestParam(value = "idCategory", defaultValue = "-1") Long idCategory,  HttpServletResponse response, Model m) {
				
		try {
			byte [] izvestajBytes = createTourPackagesDetailsPdf(idCategory);

			HttpHeaders headers = new HttpHeaders();
			headers.setContentType(MediaType.parseMediaType("application/pdf"));
			headers.setContentDispositionFormData("attachment", "destinationsReport.pdf");
			return ResponseEntity.ok().headers(headers).body(izvestajBytes);
		} catch (JRException | IOException e) {
			throw new ReportException("Greška prilikom generisanja izveštaja. ", e.getMessage());
		} 	
		
	}
	
	public byte[] createReportForReviewsPdf(Long idCategory) throws JRException, IOException, EmptyReportException {
	    JasperPrint jasperPrint = rs.createReportForReviews(idCategory);
	    return JasperExportManager.exportReportToPdf(jasperPrint);
	}
	
	public byte[] createTourPackagesDetailsPdf(Long idCategory) throws JRException, IOException, EmptyReportException {
		JasperPrint jasperPrint = rs.createTourPackagesDetailsReport(idCategory);
		return JasperExportManager.exportReportToPdf(jasperPrint);
	}
	
	@ExceptionHandler(RuntimeException.class)
	public ResponseEntity<String> handleNotFoundException(RuntimeException e) {
		return ResponseEntity.internalServerError().body(e.getMessage());
	}
	
}
