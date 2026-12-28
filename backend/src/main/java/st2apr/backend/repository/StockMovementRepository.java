package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.StockMovement;

public interface StockMovementRepository extends JpaRepository<StockMovement, Integer> {
}
