package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.User;

public interface UserRepository extends JpaRepository<User, Integer> {
}
