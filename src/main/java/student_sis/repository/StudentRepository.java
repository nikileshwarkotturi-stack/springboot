package student_sis.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import student_sis.entity.Student;

public interface StudentRepository extends JpaRepository<Student, Long> {
    boolean existsByEmail(String email);
}
