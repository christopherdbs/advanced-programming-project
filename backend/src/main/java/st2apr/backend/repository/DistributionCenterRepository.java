package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.DistributionCenter;

public interface DistributionCenterRepository extends JpaRepository<DistributionCenter, Integer> {
}
