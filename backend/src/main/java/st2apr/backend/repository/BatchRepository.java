package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.Batch;

public interface BatchRepository extends JpaRepository<Batch, Integer> {
}
