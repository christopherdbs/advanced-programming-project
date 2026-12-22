package st2apr.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import java.io.Serializable;
import java.util.Objects;

@Embeddable
public class ShipmentStockId implements Serializable {

    @Column(name = "shipment_id")
    private Integer shipmentId;

    @Column(name = "stock_id")
    private Integer stockId;

    protected ShipmentStockId() {
    }

    public ShipmentStockId(Integer shipmentId, Integer stockId) {
        this.shipmentId = shipmentId;
        this.stockId = stockId;
    }

    public Integer getShipmentId() {
        return shipmentId;
    }

    public Integer getStockId() {
        return stockId;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof ShipmentStockId other)) {
            return false;
        }
        return Objects.equals(shipmentId, other.shipmentId) && Objects.equals(stockId, other.stockId);
    }

    @Override
    public int hashCode() {
        return Objects.hash(shipmentId, stockId);
    }
}
