package com.learning.Repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.learning.Models.ContactUs;

@Repository
public interface ContactRepository extends JpaRepository<ContactUs, Integer>
{
	
}
