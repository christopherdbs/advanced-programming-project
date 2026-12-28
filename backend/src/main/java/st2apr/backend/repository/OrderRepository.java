package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.Order;

public interface OrderRepository extends JpaRepository<Order, Integer> {
}
