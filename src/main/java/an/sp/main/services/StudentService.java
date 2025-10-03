package an.sp.main.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import an.sp.main.entities.StudentEntities;
import an.sp.main.repository.StudentRepository;

@Service
public class StudentService {

    @Autowired
    private StudentRepository studentRepository;
    // Fetch student by email
    public StudentEntities getStudentByEmail(String email) {
        return studentRepository.findByEmail(email);
    }

// data update in my database   
    public StudentEntities saveOrUpdateStudent(StudentEntities student) {
        return studentRepository.save(student);  // ✅ Insert or Update
    }
// Find student image and set the Dashboard
    public StudentEntities getStudentById(Long id) {
        return studentRepository.findById(id).orElse(null);
    }

}

