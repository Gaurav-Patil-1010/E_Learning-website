package com.learning.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.learning.Models.Course;
import com.learning.services.CourseService;

@Controller
public class CourseController 
{
	@Autowired
	private CourseService couService;
	
	@GetMapping("/courseform")
	public String courseForm()
	{
		return "courseform";
	}
	
	@PostMapping("/addcourse")
	public String addCourse(Model m ,Course c)
	{
		couService.add(c);
		m.addAttribute("flag", "false");
		return "courseform";
	}
	
	@GetMapping("/courselist")
	public String courseList(Model m)
	{
		List<Course> li = couService.list();
		m.addAttribute("list" , li);
		return "courselist";
	}
	
	@GetMapping("/deletecourse/{id}")
	public String delete(@PathVariable int id)
	{
		couService.remove(id);
		return "redirect:/courselist";
	}
	
	@GetMapping("/updatecoursepage/{id}")
	public String updatepage(@PathVariable int id , Model m)
	{
		Course course = couService.find( id);
		m.addAttribute("course" , course);
		return "courseupdate";
	}
	
	@PostMapping("/updatecourse")
	public String update(Course c)
	{
		couService.update(c);
		return "redirect:/courselist";
	}
	
	@GetMapping("/courselistforstudent")
	public String getcourses(Model m)
	{
		List<Course> li = couService.list();
		m.addAttribute("list" , li);
		return "coursesforstudent";
	}
	
	
}
