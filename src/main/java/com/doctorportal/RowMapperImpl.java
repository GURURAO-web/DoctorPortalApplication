package com.doctorportal;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

public class RowMapperImpl implements RowMapper<Doctor>{

	@Override
	public Doctor mapRow(ResultSet rs, int rowNum) throws SQLException {
		Doctor doctor = new Doctor();

		doctor.setDoctor_id(rs.getInt(1));
		doctor.setDoctor_name(rs.getString(2));
		doctor.setDoctor_age(rs.getInt(3));
		doctor.setDoctor_gender(rs.getString(4));
		doctor.setDoctor_specialization(rs.getString(5));
		doctor.setDoctor_qualification(rs.getString(6));
		doctor.setDoctor_experience(rs.getInt(7));
		doctor.setDoctor_consultation_fee(rs.getDouble(8));
		doctor.setDoctor_hospital_name(rs.getString(9));
		doctor.setDoctor_department(rs.getString(10));
		doctor.setDoctor_availability(rs.getString(11));
		doctor.setDoctor_shift(rs.getString(12));
		doctor.setDoctor_license_number(rs.getString(13));
		doctor.setDoctor_data_of_joining(rs.getString(14));
		doctor.setDoctor_is_available(rs.getBoolean(15));
		
		return doctor;
	}

}
