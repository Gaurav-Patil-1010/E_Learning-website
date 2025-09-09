package com.learning.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.learning.Models.Student;
import com.learning.Repository.StudentRepository;

@Component
public class StudentService 
{
	@Autowired
	private StudentRepository studRepo;
	
	public void addStud(Student s)
	{
		studRepo.save(s);
	}
	
	public Student check(String loginId , String pwd)
	{
		return studRepo.findByloginIdAndPassword(loginId, pwd);
	}
	
	public List<Student> list()
	{
		return studRepo.findAll();
	}
	
	public void delete(int id)
	{
		studRepo.deleteById(id);
	}
	
	public Student getById(int id)
	{
		return studRepo.findById(id);
	}
}
