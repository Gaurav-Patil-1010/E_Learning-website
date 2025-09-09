package com.learning.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.learning.Models.Student;
import com.learning.services.StudentService;

@Controller
public class StudentController 
{
	@Autowired
	private StudentService studService;
	
	@GetMapping("/studentsignup")
	public String studSignUp()
	{
		return "studentsignup";
	}
	
	@GetMapping("/studsignin")
	public String studSignIn()
	{
		return "studentsignin";
	}
	
	@PostMapping("/addstudent")
	public String addFacilitator(Model m,Student s)
	{
		studService.addStud(s);
		m.addAttribute("check" , new Boolean(true));
	    return "studentsignup";
	}
	
	@PostMapping("/studcheck")
	public String studSignInCheck(@RequestParam("loginId") String loginId , @RequestParam("password") String pwd, Model m)
	{
		Student s = studService.check(loginId,pwd);
		if(s==null) 
		{
			m.addAttribute("flag" , new Boolean(true));
			return "studentsignin";
		}
		m.addAttribute("data" , s.getId());
		return "student";
	}
	
	//Student List
	@GetMapping("/studentlist")
	public String studList(Model m)
	{
		List<Student> list=studService.list();
		m.addAttribute("list",list);
		return "studentlist";
	}
	
	@GetMapping("/delete/{id}")
	public String studDelete(@PathVariable int id)
	{
		studService.delete(id);
		return "redirect:/studentlist";
	}
	
	@GetMapping("/studentprofile/{id}")
	public String studprofilePage(@PathVariable int id, Model m)
	{
		Student s = studService.getById(id);
		m.addAttribute("data", s);
		return "studentprofile";
	}
	
	@PostMapping("/updatestudentprofile")
	public String updateStudProfile(Student s , Model m)
	{
		studService.addStud(s);
		Student result = studService.getById(s.getId());
		m.addAttribute("flag" ,  new Boolean(true));
		m.addAttribute("data",result);
		return "studentprofile";
	}
}
