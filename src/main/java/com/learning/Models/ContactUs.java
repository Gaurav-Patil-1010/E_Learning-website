package com.learning.Models;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

@Entity
public class ContactUs 
{
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	@Column(name = "contact_id")
	private int id;
	
	@Column(name = "full_name")
	private String fullName;
	
	@Column(name = "email")
	private String email;
	
	@Column(name = "message")
	private String msg;

	public ContactUs() 
	{
		super();
		// TODO Auto-generated constructor stub
	}

	public ContactUs(int id, String fullName, String email, String msg) 
	{
		super();
		this.id = id;
		this.fullName = fullName;
		this.email = email;
		this.msg = msg;
	}

	public int getId() 
	{
		return id;
	}

	public void setId(int id) 
	{
		this.id = id;
	}

	public String getFullName() 
	{
		return fullName;
	}

	public void setFullName(String fullName) 
	{
		this.fullName = fullName;
	}

	public String getEmail() 
	{
		return email;
	}

	public void setEmail(String email) 
	{
		this.email = email;
	}

	public String getMsg() 
	{
		return msg;
	}

	public void setMsg(String msg)
    {
		this.msg = msg;
	}

	@Override
	public String toString() 
	{
		return "ContactUs [id=" + id + ", fullName=" + fullName + ", email=" + email + ", msg=" + msg + "]";
	}
	
	
	
}
