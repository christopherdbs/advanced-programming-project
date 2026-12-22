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
@Table(name = "order_stocks", schema = "logistics")
public class OrderStock {

    @EmbeddedId
    private OrderStockId id = new OrderStockId();

    @MapsId("orderId")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "order_id")
    private Order order;

    @MapsId("stockId")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "stock_id")
    private Stock stock;

    @Column(name = "quantity", nullable = false)
    private int quantity;

    protected OrderStock() {
    }

    OrderStock(Order order, Stock stock, int quantity) {
        this.order = order;
        this.stock = stock;
        this.quantity = quantity;
    }

    public OrderStockId getId() {
        return id;
    }

    public Order getOrder() {
        return order;
    }

    public Stock getStock() {
        return stock;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}
