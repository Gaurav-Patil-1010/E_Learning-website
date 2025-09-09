package com.learning.Repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.learning.Models.Course;


@Repository
public interface CourseRepository extends JpaRepository<Course, Integer>
{
	public Course findById(int id);
}
