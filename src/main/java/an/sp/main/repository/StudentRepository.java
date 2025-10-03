package an.sp.main.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import an.sp.main.entities.StudentEntities;


@Repository
public interface StudentRepository extends JpaRepository<StudentEntities, Long> {

    // Find student by email (used for login/session)
	StudentEntities findByEmail(String email);
}