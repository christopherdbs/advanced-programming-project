package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.Client;

public interface ClientRepository extends JpaRepository<Client, Integer> {
}
