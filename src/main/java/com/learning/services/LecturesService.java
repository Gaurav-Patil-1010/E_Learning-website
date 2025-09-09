package com.learning.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;


import com.learning.Models.Lectures;
import com.learning.Repository.LecturesRepository;

@Component
public class LecturesService 
{
	@Autowired
	private LecturesRepository lecRepo;
	
	
	public Lectures find(int id)
	{
		return lecRepo.findById(id);
	}
	
	public void upload(Lectures l)
	{
		lecRepo.save(l);
	}
	
	public List<Lectures> findAll(int courseId)
	{
		return lecRepo.findAll(courseId);
	}
	
	public List<Lectures> findAll()
	{
		return lecRepo.findAll();
	}
	
	public void delete(int id)
	{
		lecRepo.deleteById(id);
	}
}
