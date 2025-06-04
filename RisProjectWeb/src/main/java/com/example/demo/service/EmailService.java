package com.example.demo.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

import com.example.demo.dtos.EmailDTO;

import jakarta.activation.DataSource;
import jakarta.mail.internet.MimeMessage;
import jakarta.mail.util.ByteArrayDataSource;
import net.sf.jasperreports.engine.JRException;
import net.sf.jasperreports.engine.JasperCompileManager;
import net.sf.jasperreports.engine.JasperExportManager;
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperReport;
import net.sf.jasperreports.engine.data.JRBeanCollectionDataSource;

@Service
public class EmailService {

	@Autowired
	private JavaMailSender javaMailSender;
	
	@Autowired
	ReportService rs;
	
	
	public boolean slanjeMejla(EmailDTO dto, Integer flagFunction, Long idCategory ,Long userId) throws Exception {
		
		if (dto.getNaslov() == "") {
			sendEmail(dto);
			return true;
		}
		JasperPrint izvestaj = null;
	
		switch (flagFunction) {
		case 1: {
			
			izvestaj = rs.createReportForReviews(idCategory);
			if (izvestaj != null) {
				if (sendEmailWithAttachment(dto, izvestaj, flagFunction))
					return true;
			}
			return false;
		}
		case 2:{
			izvestaj = rs.createFavoriteDestinationsReport(idCategory, userId);
			if (izvestaj != null) {
				if (sendEmailWithAttachment(dto, izvestaj, flagFunction))
					return true;
			}
			return false;
		}
		case 3:{
			izvestaj = rs.createTourPackagesDetailsReport(idCategory);
			
			if (izvestaj != null) {
				if (sendEmailWithAttachment(dto, izvestaj, flagFunction))
					return true;
			}
			return false;
		}
		default:
			throw new IllegalArgumentException("Unexpected value: " + flagFunction);
		}
		
	}
	
	// slanje standardnog mejla, bez attachment-a
	private void sendEmail(EmailDTO dto) {
		SimpleMailMessage msg = new SimpleMailMessage();
		msg.setTo(dto.getTo());
		msg.setFrom(dto.getFrom());
		msg.setSubject(dto.getSubject());
		msg.setText(dto.getText());
		javaMailSender.send(msg);
	}
	
	// slanje mejla sa attachmentom - u nasem slucaju sa generisanim izvestajem
	private boolean sendEmailWithAttachment(EmailDTO dto, JasperPrint jasperReport, Integer flagFunction) {
		try {
			MimeMessage message = javaMailSender.createMimeMessage();
			MimeMessageHelper helper = new MimeMessageHelper(message, true);

			helper.setFrom(dto.getFrom());
			helper.setTo(dto.getTo());
			helper.setSubject(dto.getSubject());
			helper.setText(dto.getText());
			byte[] report = JasperExportManager.exportReportToPdf(jasperReport);
			DataSource dataSource = new ByteArrayDataSource(report, "application/pdf");
			
			//TODO: PRILAGODITI NAZIVE!!!!!!!!!!!
			switch (flagFunction) {
			case 1: {
				helper.addAttachment("recenzijeTuristickihDestinacija.pdf", dataSource);
				
				javaMailSender.send(message);
				return true;
			}
			case 2:{
				helper.addAttachment("spisakOmiljenihDestinacija.pdf", dataSource);
				
				javaMailSender.send(message);
				return true;
			}
			case 3:{
				helper.addAttachment("spisakTuristickihDestinacija.pdf", dataSource);
				
				javaMailSender.send(message);
				return true;
			}default:
				helper.addAttachment("spisakTuristickihDestinacija.pdf", dataSource);
				
				javaMailSender.send(message);
				return true;
			}
				
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}
}
