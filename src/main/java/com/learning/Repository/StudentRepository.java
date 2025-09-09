package com.learning.Repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.learning.Models.Student;

public interface StudentRepository extends JpaRepository<Student, Integer>
{
	@Query(value = "SELECT * FROM students WHERE login_id = ? AND password = ?" , nativeQuery = true)
	public Student findByloginIdAndPassword(String loginId , String password);
	
	public Student findById(int id);
}
