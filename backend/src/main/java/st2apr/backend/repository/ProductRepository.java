package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.Product;

public interface ProductRepository extends JpaRepository<Product, Integer> {
}
