package com.learning.Models;

import java.util.Arrays;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.Lob;
import jakarta.persistence.ManyToOne;

@Entity
public class Lectures 
{
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	@Column(name = "lecture_id")
	private int id;
	
	private String videoName;
	
	@Lob
	@Column(columnDefinition = "LONGBLOB")
	private byte[] video;
	
	@ManyToOne
	@JoinColumn(name = "course_id")
	private Course course;

	public Lectures() {
		super();
		// TODO Auto-generated constructor stub
	}

	public Lectures(int id, String videoName, byte[] video, Course course) {
		super();
		this.id = id;
		this.videoName = videoName;
		this.video = video;
		this.course = course;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getVideoName() {
		return videoName;
	}

	public void setVideoName(String videoName) {
		this.videoName = videoName;
	}

	public byte[] getVideo() {
		return video;
	}

	public void setVideo(byte[] video) {
		this.video = video;
	}

	public Course getCourse() {
		return course;
	}

	public void setCourse(Course course) {
		this.course = course;
	}

	@Override
	public String toString() {
		return "Lectures [id=" + id + ", videoName=" + videoName + ", video=" + Arrays.toString(video) + ", course="
				+ course + "]";
	}
	
	
}
