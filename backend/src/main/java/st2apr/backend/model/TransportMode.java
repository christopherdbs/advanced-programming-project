package st2apr.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;
import st2apr.backend.model.enums.TransportType;

@Entity
@Table(name = "transport_modes", schema = "logistics")
public class TransportMode {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "transport_mode_id")
    private Integer id;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    @Column(name = "type", nullable = false)
    private TransportType type;

    @Column(name = "cold_chain", nullable = false)
    private boolean coldChain;

    public Integer getId() {
        return id;
    }

    public TransportType getType() {
        return type;
    }

    public void setType(TransportType type) {
        this.type = type;
    }

    public boolean isColdChain() {
        return coldChain;
    }

    public void setColdChain(boolean coldChain) {
        this.coldChain = coldChain;
    }
}
