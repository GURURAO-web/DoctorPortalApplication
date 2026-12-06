package com.doctorportal;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
public class DoctorController {

	@Autowired
	DoctorDAO doctorDao;

	@RequestMapping(value={"/index"})
	public String homepage(Model model){
		List<Doctor>doctorsList=doctorDao.getAllDoctorInfo();
		model.addAttribute("list",doctorsList);
		return "index";
	}
	
//	Display Add Doctor form
	@RequestMapping(value="/add-doctor", method=RequestMethod.GET)
	public String showAddDoctorForm(Model model) {
		model.addAttribute("doctor", new Doctor());
		return "add-doctor";
	}
	
//	Process Add Doctor form submission
	@RequestMapping(value = "/add", method = RequestMethod.POST)
	public String addDoctor(@ModelAttribute("doctor") Doctor doctor) {
		doctorDao.insert(doctor);
		return "redirect:/index";
	}
	
//	Deleting the values
	@RequestMapping(value = "deletedoctor/{id}")
	public String deleteDoctor(@PathVariable("id") Integer id) {
		doctorDao.delete(id);
		return "redirect:/index"; // WEB-INF/views/index.jsp
	}
	
//	Deleting the values
	@RequestMapping(value = "editdoctorform/{id}")
	public String editDoctorform(@PathVariable("id") Integer id, Model model) {
		Doctor doctor = doctorDao.getDoctor(id);
		model.addAttribute("doctor", doctor);
		return "update_doctor"; // WEB-INF/views/index.jsp
	}	
	
	@RequestMapping(value="update", method = RequestMethod.POST)
	public String updateDoctor(@ModelAttribute("doctor") Doctor doctor) {
		doctorDao.update(doctor);
		return "redirect:/index";
	}


}
