package an.sp.main.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.PathVariable;

import an.sp.main.entities.StudentEntities;
import an.sp.main.entities.Users;
import an.sp.main.services.StudentService;
import jakarta.servlet.http.HttpSession;

@Controller
public class StudentController {
	
	@Autowired
	private StudentService studentService;
    
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        Users loggedInUser = (Users) session.getAttribute("loggedInUser");
        
        if (loggedInUser == null) {
            return "redirect:/login"; // login page
        }
       
        StudentEntities student1 = studentService.getStudentByEmail(loggedInUser.getEmail());
        
        // Add both objects
        model.addAttribute("student", loggedInUser);  
        model.addAttribute("student1", student1);  
        return "Student"; // dashboard.jsp
    }
    
    
    @GetMapping("/StudentProfile")
    public String studentProfile1(HttpSession session, Model model) {
        Users loggedInUser = (Users) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/login";
        }
    
        String email = loggedInUser.getEmail(); // ✅ get email
        StudentEntities student = studentService.getStudentByEmail(email);
       
        model.addAttribute("student", student);
        model.addAttribute("student1", loggedInUser);
        return "StudentProfile";
    } 

    @GetMapping("/applyJob")
    public String applyJob(HttpSession session, Model model) {
        Users student = (Users) session.getAttribute("loggedInUser");
        if (student == null) {
            return "redirect:/login";
        }
        model.addAttribute("student", student);
        return "ApplyJob";
    }

    @GetMapping("/myApplications")
    public String myApplications(HttpSession session, Model model) {
        Users student = (Users) session.getAttribute("loggedInUser");
        if (student == null) {
            return "redirect:/login";
        }
        model.addAttribute("student", student);
        return "MyApplications";
    }

    @GetMapping("/status")
    public String status(HttpSession session, Model model) {
        Users student = (Users) session.getAttribute("loggedInUser");
        if (student == null) {
            return "redirect:/login";
        }
        model.addAttribute("student", student);
        return "StatusNotifications";
    }
    
    
// file update   
    @PostMapping("/updateProfile")
    public String updateProfile(@ModelAttribute StudentEntities studentProfile,
                                @RequestParam("file") MultipartFile file,
                                HttpSession session,
                                RedirectAttributes redirectAttributes) {
        Users loggedInUser = (Users) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            redirectAttributes.addFlashAttribute("Error", "Session expired. Please log in again.");
            return "redirect:/login";
        }

        try {
            // Fetch existing profile
            StudentEntities existingProfile = studentService.getStudentByEmail(loggedInUser.getEmail());

            if (existingProfile == null) {
                // first time create
                existingProfile = new StudentEntities();
                existingProfile.setEmail(loggedInUser.getEmail());
                existingProfile.setUser(loggedInUser);
            }

            // Update fields
            existingProfile.setMobile(studentProfile.getMobile());
            existingProfile.setResumeFile(studentProfile.getResumeFile());
            existingProfile.setJobStatus(studentProfile.getJobStatus());
            existingProfile.setDesignation(studentProfile.getDesignation());
            existingProfile.setExperience(studentProfile.getExperience());
            existingProfile.setSkills(studentProfile.getSkills());
            existingProfile.setQualification(studentProfile.getQualification());
            existingProfile.setSpecialization(studentProfile.getSpecialization());
            existingProfile.setInstitute(studentProfile.getInstitute());
            existingProfile.setPassingYear(studentProfile.getPassingYear());
            existingProfile.setCurrency(studentProfile.getCurrency());
            existingProfile.setSalary(studentProfile.getSalary());
            existingProfile.setSalaryUnit(studentProfile.getSalaryUnit());
            existingProfile.setJobType(studentProfile.getJobType());
            existingProfile.setLinkedin(studentProfile.getLinkedin());
            existingProfile.setGithub(studentProfile.getGithub());

            //Save image only if uploaded
            if (!file.isEmpty()) {
                existingProfile.setProfilePhoto(file.getBytes()); // binary
                existingProfile.setProfilePhotoName(file.getOriginalFilename()); // file name
            }


            studentService.saveOrUpdateStudent(existingProfile);

            redirectAttributes.addFlashAttribute("Successfull", "Profile updated successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("Error", "Something went wrong while updating your profile.");
        }

        return "redirect:/StudentProfile";
    }

//    Find Student profile photo .....
    @GetMapping("/student/photo/{id}")
    @ResponseBody
    public ResponseEntity<byte[]> getStudentPhoto(@PathVariable Long id) {
        StudentEntities student = studentService.getStudentById(id);

        if (student != null && student.getProfilePhoto() != null) {
            MediaType mediaType = MediaType.IMAGE_JPEG;

            if (student.getProfilePhotoName() != null &&
                student.getProfilePhotoName().toLowerCase().endsWith(".png")) {
                mediaType = MediaType.IMAGE_PNG;
            }

            return ResponseEntity.ok()
                    .header(HttpHeaders.CONTENT_DISPOSITION,
                            "inline; filename=\"" + student.getProfilePhotoName() + "\"")
                    .contentType(mediaType)
                    .body(student.getProfilePhoto());
        }

        return ResponseEntity.notFound().build();
    }


}
