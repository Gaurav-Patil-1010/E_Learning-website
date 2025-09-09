package com.learning.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.learning.Models.Course;
import com.learning.Repository.CourseRepository;

@Component
public class CourseService 
{
	@Autowired
	private CourseRepository couRepo;
	
	public void add(Course c)
	{
		couRepo.save(c);
	}
	
	public List<Course> list()
	{
		return couRepo.findAll();
	}
	
	public void remove(int id)
	{
		couRepo.deleteById(id);
	}
	
	public Course find(int id)
	{
		return couRepo.findById(id);
	}
	
	public void update(Course c)
	{
		couRepo.save(c);
	}
}
