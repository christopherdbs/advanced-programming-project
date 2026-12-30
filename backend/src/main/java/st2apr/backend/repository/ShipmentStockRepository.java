package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.ShipmentStock;
import st2apr.backend.model.ShipmentStockId;

public interface ShipmentStockRepository extends JpaRepository<ShipmentStock, ShipmentStockId> {
}
