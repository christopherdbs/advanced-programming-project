package st2apr.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import st2apr.backend.model.Site;

public interface SiteRepository extends JpaRepository<Site, Integer> {
}
