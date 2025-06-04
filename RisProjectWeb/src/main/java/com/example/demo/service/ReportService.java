package com.example.demo.service;

import java.io.IOException;
import java.io.InputStream;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.exceptions.EmptyReportException;
import com.example.demo.repositories.CategoryRepository;
import com.example.demo.repositories.TourPackageRepository;
import com.example.demo.repositories.UserRepository;

import model.Category;
import model.Tourpackage;
import model.User;
import net.sf.jasperreports.engine.JRException;
import net.sf.jasperreports.engine.JasperCompileManager;
import net.sf.jasperreports.engine.JasperExportManager;
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperReport;
import net.sf.jasperreports.engine.data.JRBeanCollectionDataSource;

@Service
public class ReportService {

	@Autowired
	PackageReviewService prs;
	
	@Autowired
	FavoriteService fs;
	
	@Autowired
	UserRepository ur;
	
	@Autowired
	TourPackageRepository tpr;
	
	@Autowired
	CategoryRepository cr;
	
	public byte[] createReportForReviews(Long idCategory) throws JRException, IOException, EmptyReportException {
		
		System.out.println("KAtegorija" + idCategory);
		
		if(prs.findByCategory(idCategory).size() == 0) {
			throw new EmptyReportException("Izvestaj sa recenzijama je prazan, nema recenzija za izabrane destinacije. Molim Vas vratite se nazad.");
		}
		
		//dodati upit
		JRBeanCollectionDataSource dataSource = new JRBeanCollectionDataSource(prs.findByCategory(idCategory));
		InputStream inputStream = this.getClass().getResourceAsStream("/jasperreports/reviewReports_2.jrxml");
		
		JasperReport jasperReport = JasperCompileManager.compileReport(inputStream);
		
		Map<String, Object> parameters = new HashMap<String, Object>();
		parameters.put("dateCreate", LocalDate.now());
		
		JasperPrint jasperPrint = JasperFillManager.fillReport(jasperReport, parameters, dataSource);
		
		inputStream.close();
		
		return JasperExportManager.exportReportToPdf(jasperPrint);
	}

	public byte[] createFavoriteDestinationsReport(Long idCategory, Long userId) throws JRException, IOException, EmptyReportException {
		
		if(ur.findById(userId).isEmpty()) {
			return null;
		}
		
		User user = ur.findById(userId).get();
		List<Tourpackage> favorites = null;
		
		if(idCategory != -1) {
			favorites = fs.findFavoritesTourpackagesByUserAndCategoryId( user, idCategory);
		} else {
			favorites = fs.findFavoritesTourpackagesByUser(user);	
		}
		
		if(favorites.size() == 0) {
			throw new EmptyReportException("Izvestaj sa omiljenim destinacijama je prazan, dati korisnik nema izabrane omiljene destinacije. Molim Vas vratite se nazad.");
		}
		
		JRBeanCollectionDataSource dataSource = new JRBeanCollectionDataSource(favorites);
		InputStream inputStream   = getClass().getResourceAsStream("/jasperreports/favoriteDestinations.jrxml");
		JasperReport jasperReport = JasperCompileManager.compileReport(inputStream);
		
		Map<String, Object> parameters = new HashMap<>();
		parameters.put("userEmail", user.getEmail());
		
		JasperPrint jasperPrint  = JasperFillManager.fillReport(jasperReport, parameters, dataSource);
		
		inputStream.close();
		return JasperExportManager.exportReportToPdf(jasperPrint);
	}

	public byte[] createTourPackagesDetailsReport(Long idCategory) throws JRException, IOException, EmptyReportException {
		
		List<Tourpackage> destinations = null;
		
		if(idCategory != -1) {
			Category category = cr.findById(idCategory);
			destinations = tpr.findTourpackagesByCategory(category);
		} else {
			destinations = tpr.findAllOrderByCategory();	
		}
		
		if(destinations.size() == 0) {
			throw new EmptyReportException("Izvestaj sa destinacijama je prazan, nema ponudjenih destinacija. Molim Vas vratite se nazad.");
		}
		
		JRBeanCollectionDataSource dataSource = new JRBeanCollectionDataSource(destinations);
		
		InputStream inputStream = getClass().getResourceAsStream("/jasperreports/destinationsReport.jrxml");
		JasperReport jasperReport = JasperCompileManager.compileReport(inputStream);
		
		Map<String, Object> parameters = new HashMap<>();
		//parameters.put("userEmail", user.getEmail());
		
		JasperPrint jasperPrint = JasperFillManager.fillReport(jasperReport, parameters, dataSource);
		inputStream.close();
		
		return JasperExportManager.exportReportToPdf(jasperPrint);
	}
	
}
