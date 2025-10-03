package an.sp.main.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import an.sp.main.entities.RecruiterEntities;
import an.sp.main.repository.RecruiterRepository;

@Service
public class RecruiterService {

	@Autowired
	private RecruiterRepository  recruiterRepository;
	
	public RecruiterEntities getRecruiterByEmail(String email) {
		return recruiterRepository.findByEmail(email);
	}
	
	public RecruiterEntities getRecruiterById(Long id) {
		return recruiterRepository.findById(id).orElse(null);
	}
	
    public RecruiterEntities saveOrUpdateRecruiter(RecruiterEntities recruiter) {
        return recruiterRepository.save(recruiter);
    }
		
}