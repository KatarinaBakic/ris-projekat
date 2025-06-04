package com.example.demo.exceptions;

public class EmailNotSentException extends RuntimeException {
	private static final long serialVersionUID = 1L;
	
	public EmailNotSentException(String message) {
		super(message);
	}

}
