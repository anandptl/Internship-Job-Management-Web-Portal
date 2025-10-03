package an.sp.main.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import an.sp.main.entities.RecruiterEntities;
import an.sp.main.entities.Users;
import an.sp.main.services.RecruiterService;
import jakarta.servlet.http.HttpSession;

@Controller
public class RecruiterController {
	@Autowired
	private RecruiterService recruiterService;
    
    @GetMapping("/Recruiterdashboard")
    public String dashboard(HttpSession session, Model model) {
        Users loggedInUser = (Users) session.getAttribute("loggedInUser");
        
        if (loggedInUser == null) {
            return "redirect:/login"; // login page
        }
       
        RecruiterEntities recruiter = recruiterService.getRecruiterByEmail(loggedInUser.getEmail());
        
        // Add both objects
        model.addAttribute("recruiter", loggedInUser);  
        model.addAttribute("recruiter1", recruiter);  
        return "Recruiter"; // dashboard.jsp
    }
    
    
    @GetMapping("/RecruiterProfile")
    public String studentProfile1(HttpSession session, Model model) {
        Users loggedInUser = (Users) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/login";
        }
        
        String email = loggedInUser.getEmail();
        RecruiterEntities recruiter = recruiterService.getRecruiterByEmail(email);
       
        model.addAttribute("recruiter", loggedInUser);
        model.addAttribute("recruiter1", recruiter);
        return "RecruiterProfile";
    } 

//    @GetMapping("/applyJob")
//    public String applyJob(HttpSession session, Model model) {
//        Users student = (Users) session.getAttribute("loggedInUser");
//        if (student == null) {
//            return "redirect:/";
//        }
//        model.addAttribute("student", student);
//        return "ApplyJob";
//    }
//
//    @GetMapping("/myApplications")
//    public String myApplications(HttpSession session, Model model) {
//        Users student = (Users) session.getAttribute("loggedInUser");
//        if (student == null) {
//            return "redirect:/";
//        }
//        model.addAttribute("student", student);
//        return "MyApplications";
//    }
//
//    @GetMapping("/status")
//    public String status(HttpSession session, Model model) {
//        Users student = (Users) session.getAttribute("loggedInUser");
//        if (student == null) {
//            return "redirect:/";
//        }
//        model.addAttribute("student", student);
//        return "StatusNotifications";
//    }
//    
//    
// file update   
    @PostMapping("/updateRecrProfile")
    public String updateProfile(@ModelAttribute RecruiterEntities recruiterProfile,
                                @RequestParam("file") MultipartFile file,
                                HttpSession session,
                                RedirectAttributes redirectAttributes) {
        Users loggedInUser = (Users) session.getAttribute("loggedInUser");
        
        System.out.println("run update recruiter profile ");

        if (loggedInUser == null) {
            redirectAttributes.addFlashAttribute("Error", "Session expired. Please log in again.");
            return "redirect:/login";
        }

        try {
            // Fetch existing recruiter profile
            RecruiterEntities existingProfile = recruiterService.getRecruiterByEmail(loggedInUser.getEmail());

            if (existingProfile == null) {
                // First-time create
                existingProfile = new RecruiterEntities();
                existingProfile.setEmail(loggedInUser.getEmail());
                existingProfile.setUser(loggedInUser);
            }

            // Update all fields from form
            existingProfile.setMobile(recruiterProfile.getMobile());
            existingProfile.setCompanyName(recruiterProfile.getCompanyName());
            existingProfile.setCompanyWebsite(recruiterProfile.getCompanyWebsite());
            existingProfile.setCompanyAddress(recruiterProfile.getCompanyAddress());
            existingProfile.setIndustryType(recruiterProfile.getIndustryType());
            existingProfile.setLinkedinProfile(recruiterProfile.getLinkedinProfile());
            existingProfile.setCompanyLinkedIn(recruiterProfile.getCompanyLinkedIn());

            // Save image only if uploaded
            if (!file.isEmpty()) {
                existingProfile.setProfilePhoto(file.getBytes());       // binary
                existingProfile.setProfilePhotoName(file.getOriginalFilename()); // file name
            }

            // Save or update in DB
            recruiterService.saveOrUpdateRecruiter(existingProfile);

            redirectAttributes.addFlashAttribute("Successfull", "Profile updated successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("Error", "Something went wrong while updating your profile.");
        }

        return "redirect:/RecruiterProfile";
    }


//    Find Student profile photo .....
    @GetMapping("/recruiter/photo/{id}")
    @ResponseBody
    public ResponseEntity<byte[]> getStudentPhoto(@PathVariable Long id) {
    	RecruiterEntities student = recruiterService.getRecruiterById(id);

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
