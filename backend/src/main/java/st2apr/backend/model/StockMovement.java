package st2apr.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;
import java.time.Instant;
import org.hibernate.annotations.Immutable;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;
import st2apr.backend.model.enums.MovementType;

@Entity
@Immutable
@Table(name = "stock_movements", schema = "inventory")
public class StockMovement {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "movement_id")
    private Integer id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "stock_id", nullable = false)
    private Stock stock;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    @Column(name = "movement_type", nullable = false)
    private MovementType movementType;

    @Column(name = "quantity", nullable = false)
    private int quantity;

    @Column(name = "movement_date", nullable = false)
    private Instant movementDate;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "shipment_id")
    private Shipment shipment;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "performed_by")
    private User performedBy;

    @Column(name = "reason", length = 500)
    private String reason;

    protected StockMovement() {
    }

    public StockMovement(Stock stock, MovementType movementType, int quantity,
                         Shipment shipment, User performedBy, String reason) {
        this.stock = stock;
        this.movementType = movementType;
        this.quantity = quantity;
        this.shipment = shipment;
        this.performedBy = performedBy;
        this.reason = reason;
    }

    @PrePersist
    void onCreate() {
        movementDate = Instant.now();
    }

    public Integer getId() {
        return id;
    }

    public Stock getStock() {
        return stock;
    }

    public MovementType getMovementType() {
        return movementType;
    }

    public int getQuantity() {
        return quantity;
    }

    public Instant getMovementDate() {
        return movementDate;
    }

    public Shipment getShipment() {
        return shipment;
    }

    public User getPerformedBy() {
        return performedBy;
    }

    public String getReason() {
        return reason;
    }
}
