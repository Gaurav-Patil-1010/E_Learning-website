package com.learning.controllers;

import java.io.IOException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.StreamUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.learning.Models.Course;
import com.learning.Models.Lectures;
import com.learning.services.CourseService;
import com.learning.services.LecturesService;

import jakarta.servlet.http.HttpServletResponse;

@Controller
public class LecturesController 
{
	@Autowired
	private LecturesService lecService;
	
	@Autowired
	private CourseService couService;
	
	@GetMapping("/uploadpage/{id}")
	public String uploadPage(@PathVariable int id , Model m)
	{
		m.addAttribute("courseId", id);
		return "lecturesform";
	}
	
	@PostMapping("/uploadlecture")
	public String uploadLecture(@RequestParam("id") int course_id , @RequestParam("lectureName") String name , @RequestParam("videoFile") MultipartFile video , Model m)throws Exception
	{
		Course course = couService.find(course_id);
		Lectures lec=new Lectures();
		lec.setCourse(course);
		lec.setVideoName(name);
		lec.setVideo(video.getBytes());
		lecService.upload(lec);
		m.addAttribute("flag","true");
		return "lecturesform";
	}
	
	@GetMapping("/lectures/{id}")
	public String lectures(@PathVariable("id") int courseId , Model m)
	{
		List<Lectures> li = lecService.findAll(courseId);
		m.addAttribute("list", li);
		return "lectures";
	}
	
	@GetMapping("/play/{id}")
	public void playVideo(@PathVariable("id") int id, HttpServletResponse response) throws IOException 
	{
	    Lectures lecture = lecService.find(id);
	    response.setContentType("video/mp4");
	    StreamUtils.copy(lecture.getVideo(), response.getOutputStream());
	}

	@GetMapping("/deletepage")
	public String deletePage(Model m)
	{
		List<Lectures> li=lecService.findAll();
		m.addAttribute("list",li);
		return "lecturedeletepage";
	}
	
	@GetMapping("/deletelecture/{id}")
	public String delete(@PathVariable int id)
	{
		lecService.delete(id);
		return "redirect:/deletepage";
	}
}
