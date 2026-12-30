package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.OrderStock;
import st2apr.backend.model.OrderStockId;

public interface OrderStockRepository extends JpaRepository<OrderStock, OrderStockId> {
}
