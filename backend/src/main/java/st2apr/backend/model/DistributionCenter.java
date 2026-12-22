package st2apr.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.PrimaryKeyJoinColumn;
import jakarta.persistence.Table;

@Entity
@Table(name = "distribution_centers", schema = "organization")
@PrimaryKeyJoinColumn(name = "site_id")
public class DistributionCenter extends Site {

    @Column(name = "capacity", nullable = false)
    private int capacity;

    @Column(name = "cold_storage", nullable = false)
    private boolean coldStorage;

    public int getCapacity() {
        return capacity;
    }

    public void setCapacity(int capacity) {
        this.capacity = capacity;
    }

    public boolean isColdStorage() {
        return coldStorage;
    }

    public void setColdStorage(boolean coldStorage) {
        this.coldStorage = coldStorage;
    }
}
