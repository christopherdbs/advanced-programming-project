package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.Stock;

public interface StockRepository extends JpaRepository<Stock, Integer> {
}
