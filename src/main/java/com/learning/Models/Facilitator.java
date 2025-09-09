package com.learning.Models;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "facilitators")
public class Facilitator 
{
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	@Column(name = "fac_id")
	private int id;
	
	@Column(name = "first_name")
	private String fName;
	
	@Column(name = "last_name")
	private String lName;
	
	private String loginId;
	private String email;
	
	@Column(name = "password")
	private String pwd;
	
	@Column(name = "confirm_password")
	private String cPwd;
	
	private String contactNo;
	private String gender;
	private String expertise;
	
	public Facilitator() {
		super();
		// TODO Auto-generated constructor stub
	}

	public Facilitator(int id, String fName, String lName, String loginId, String email, String pwd, String cPwd,
			String contactNo, String gender, String expertise) {
		super();
		this.id = id;
		this.fName = fName;
		this.lName = lName;
		this.loginId = loginId;
		this.email = email;
		this.pwd = pwd;
		this.cPwd = cPwd;
		this.contactNo = contactNo;
		this.gender = gender;
		this.expertise = expertise;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getfName() {
		return fName;
	}

	public void setfName(String fName) {
		this.fName = fName;
	}

	public String getlName() {
		return lName;
	}

	public void setlName(String lName) {
		this.lName = lName;
	}

	public String getLoginId() {
		return loginId;
	}

	public void setLoginId(String loginId) {
		this.loginId = loginId;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPwd() {
		return pwd;
	}

	public void setPwd(String pwd) {
		this.pwd = pwd;
	}

	public String getcPwd() {
		return cPwd;
	}

	public void setcPwd(String cPwd) {
		this.cPwd = cPwd;
	}

	public String getContactNo() {
		return contactNo;
	}

	public void setContactNo(String contactNo) {
		this.contactNo = contactNo;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getExpertise() {
		return expertise;
	}

	public void setExpertise(String expertise) {
		this.expertise = expertise;
	}

	@Override
	public String toString() 
	{
		return "Facilitator [id=" + id + ", fName=" + fName + ", lName=" + lName + ", loginId=" + loginId + ", email="
				+ email + ", pwd=" + pwd + ", cPwd=" + cPwd + ", contactNo=" + contactNo + ", gender=" + gender
				+ ", expertise=" + expertise + "]";
	}
	
	
}
