package com.doctorportal;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;

public class DoctorDAO {

	private JdbcTemplate jdbcTemplate;

	public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	public int insert(Doctor doctor) {
		String sql = "INSERT INTO doctors("
			+"doctor_name, doctor_age,doctor_gender,"
			+ "doctor_specialization, doctor_qualification,"
			+ "doctor_experience, doctor_consultation_fee,"
			+ "doctor_hospital_name, doctor_department,"
			+ "doctor_availability, doctor_shift,"
			+ "doctor_license_number, doctor_date_of_joining,"
			+"doctor_is_available"
			+") values("
			+"?,?,?,?,?,?,?,?,?,?,?,?,?,?"
			+")";

		return jdbcTemplate.update(
				sql,
				doctor.getDoctor_name(),
				doctor.getDoctor_age(),
				doctor.getDoctor_gender(),
				doctor.getDoctor_specialization(),
				doctor.getDoctor_qualification(),
				doctor.getDoctor_experience(),
				doctor.getDoctor_consultation_fee(),
				doctor.getDoctor_hospital_name(),
				doctor.getDoctor_department(),
				doctor.getDoctor_availability(),
				doctor.getDoctor_shift(),
				doctor.getDoctor_license_number(),
				doctor.getDoctor_data_of_joining(),
				doctor.getDoctor_is_available()
				);
	}
	
	public List<Doctor> getAllDoctorInfo(){
		String sql = "select * from doctors";
		
		return jdbcTemplate.query(sql, new RowMapperImpl());
	}
	
	public int delete(int id) {
		String sql = "delete from doctors where doctor_id='" + id+ "'";
		return jdbcTemplate.update(sql);
	}
	
	public Doctor getDoctor(Integer id) {
		String sql="Select * from doctors where doctor_id =" + id;
		return jdbcTemplate.queryForObject(sql, new RowMapperImpl());
	}
	
	public int update(Doctor doctor) {

	    String sql = "UPDATE doctors SET "
	            + "doctor_name = ?, "
	            + "doctor_age = ?, "
	            + "doctor_gender = ?, "
	            + "doctor_specialization = ?, "
	            + "doctor_qualification = ?, "
	            + "doctor_experience = ?, "
	            + "doctor_consultation_fee = ?, "
	            + "doctor_hospital_name = ?, "
	            + "doctor_department = ?, "
	            + "doctor_availability = ?, "
	            + "doctor_shift = ?, "
	            + "doctor_license_number = ?, "
	            + "doctor_data_of_joining = ?, "
	            + "doctor_is_available = ? "
	            + "WHERE doctor_id = ?";

	    return jdbcTemplate.update(sql,
	            doctor.getDoctor_name(),
	            doctor.getDoctor_age(),
	            doctor.getDoctor_gender(),
	            doctor.getDoctor_specialization(),
	            doctor.getDoctor_qualification(),
	            doctor.getDoctor_experience(),
	            doctor.getDoctor_consultation_fee(),
	            doctor.getDoctor_hospital_name(),
	            doctor.getDoctor_department(),
	            doctor.getDoctor_availability(),
	            doctor.getDoctor_shift(),
	            doctor.getDoctor_license_number(),
	            doctor.getDoctor_data_of_joining(),
	            doctor.getDoctor_is_available(),
	            doctor.getDoctor_id()
	    );
	}
}
