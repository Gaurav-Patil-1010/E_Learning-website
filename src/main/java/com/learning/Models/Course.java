package com.learning.Models;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "courses")
public class Course 
{
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	@Column(name = "course_id")
	private int id;
	
	@Column(name = "course_name")
	private String cName;
	
	private String description;
	
	@Column(name = "duration (months)")
	private String duration;
	private String category;
	private String trainer;
	
	public Course() {
		super();
		// TODO Auto-generated constructor stub
	}

	public Course(int id, String cName, String description, String duration, String category, String trainer) {
		super();
		this.id = id;
		this.cName = cName;
		this.description = description;
		this.duration = duration;
		this.category = category;
		this.trainer = trainer;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getcName() {
		return cName;
	}

	public void setcName(String cName) {
		this.cName = cName;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getDuration() {
		return duration;
	}

	public void setDuration(String duration) {
		this.duration = duration;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public String getTrainer() {
		return trainer;
	}

	public void setTrainer(String trainer) {
		this.trainer = trainer;
	}

	@Override
	public String toString() {
		return "Course [id=" + id + ", cName=" + cName + ", description=" + description + ", duration=" + duration
				+ ", category=" + category + ", trainer=" + trainer + "]";
	}
	
	
	
}
