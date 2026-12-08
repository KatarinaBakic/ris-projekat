package com.example.demo.exceptions;

public class EmptyReportException extends RuntimeException {

	private static final long serialVersionUID = 1L;
	
	public EmptyReportException(String message) {
		super(message);
	}

}
