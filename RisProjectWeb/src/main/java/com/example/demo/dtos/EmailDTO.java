package com.example.demo.dtos;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public class EmailDTO {

	//nemamo validaciju za naslov knjige jer ćemo imati opciju i da pošaljemo 
	//jednostavan mail, bez attachment-a
	 private String naslov;

	@NotBlank(message = "Subject ne sme biti prazan.")
    @Size(max = 150, message = "Subject ne sme biti duži od 150 karaktera.")
    private String subject;
	    
	@NotBlank(message = "Email adresa pošiljaoca ne sme biti prazna.")
	@Email(message = "Email adresa pošiljaoca nije validna.")
    private String from;

    @NotBlank(message = "Email adresa primaoca ne sme biti prazna.")
    @Email(message = "Email adresa primaoca nije validna.")
    private String to;

    @NotBlank(message = "Tekst poruke ne sme biti prazan.")
    @Size(max = 1000, message = "Tekst poruke ne sme biti duži od 1000 karaktera.")
    private String text;
	    
	    
	public String getNaslov() {
		return naslov;
	}
	public void setNaslov(String naslov) {
		this.naslov = naslov;
	}
	public String getSubject() {
		return subject;
	}
	public void setSubject(String subject) {
		this.subject = subject;
	}
	public String getTo() {
		return to;
	}
	public void setTo(String to) {
		this.to = to;
	}
	public String getText() {
		return text;
	}
	public void setText(String text) {
		this.text = text;
	}
	public String getFrom() {
		return from;
	}
	public void setFrom(String from) {
		this.from = from;
	}
}
