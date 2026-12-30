package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.Supplier;

public interface SupplierRepository extends JpaRepository<Supplier, Integer> {
}
