package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.TransportMode;

public interface TransportModeRepository extends JpaRepository<TransportMode, Integer> {
}
