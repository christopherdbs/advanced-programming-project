package st2apr.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "products", schema = "catalog")
public class Product {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "product_id")
    private Integer id;

    @Column(name = "name", nullable = false, length = 100)
    private String name;

    @Column(name = "cip_code", nullable = false, unique = true, length = 20)
    private String cipCode;

    @Column(name = "temperature_sensitive", nullable = false)
    private boolean temperatureSensitive;

    public Integer getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCipCode() {
        return cipCode;
    }

    public void setCipCode(String cipCode) {
        this.cipCode = cipCode;
    }

    public boolean isTemperatureSensitive() {
        return temperatureSensitive;
    }

    public void setTemperatureSensitive(boolean temperatureSensitive) {
        this.temperatureSensitive = temperatureSensitive;
    }
}
