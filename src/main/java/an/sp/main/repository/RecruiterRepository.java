package an.sp.main.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import an.sp.main.entities.RecruiterEntities;

@Repository
public interface RecruiterRepository extends JpaRepository<RecruiterEntities, Long> {
	RecruiterEntities findByEmail(String email);
}
