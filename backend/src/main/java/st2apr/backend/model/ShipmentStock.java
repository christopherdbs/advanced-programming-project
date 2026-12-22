package st2apr.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.MapsId;
import jakarta.persistence.Table;

@Entity
@Table(name = "shipment_stocks", schema = "logistics")
public class ShipmentStock {

    @EmbeddedId
    private ShipmentStockId id = new ShipmentStockId();

    @MapsId("shipmentId")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "shipment_id")
    private Shipment shipment;

    @MapsId("stockId")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "stock_id")
    private Stock stock;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "order_id", nullable = false, updatable = false)
    private Order order;

    @Column(name = "quantity", nullable = false)
    private int quantity;

    protected ShipmentStock() {
    }

    ShipmentStock(Shipment shipment, Stock stock, int quantity) {
        this.shipment = shipment;
        this.stock = stock;
        this.order = shipment.getOrder();
        this.quantity = quantity;
    }

    public ShipmentStockId getId() {
        return id;
    }

    public Shipment getShipment() {
        return shipment;
    }

    public Stock getStock() {
        return stock;
    }

    public Order getOrder() {
        return order;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}
