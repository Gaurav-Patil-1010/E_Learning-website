package com.learning.Repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.learning.Models.Lectures;

public interface LecturesRepository extends JpaRepository<Lectures, Integer>
{
	@Query(value = "SELECT lectures.lecture_id,lectures.course_id,courses.course_name, lectures.video_name,lectures.video FROM lectures INNER JOIN courses ON lectures.course_id = courses.course_id WHERE lectures.course_id = ?" , nativeQuery = true)
	public List<Lectures> findAll(int id);
	
	public Lectures findById(int id);
}
