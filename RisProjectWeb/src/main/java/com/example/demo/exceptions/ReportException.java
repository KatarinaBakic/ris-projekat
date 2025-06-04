package com.example.demo.exceptions;

public class ReportException extends RuntimeException {
	private static final long serialVersionUID = 1L;
	
	public ReportException(String message, String error) {
		super(message+error);
	}
}
