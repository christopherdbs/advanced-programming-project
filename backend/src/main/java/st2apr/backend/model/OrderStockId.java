package st2apr.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import java.io.Serializable;
import java.util.Objects;

@Embeddable
public class OrderStockId implements Serializable {

    @Column(name = "order_id")
    private Integer orderId;

    @Column(name = "stock_id")
    private Integer stockId;

    protected OrderStockId() {
    }

    public OrderStockId(Integer orderId, Integer stockId) {
        this.orderId = orderId;
        this.stockId = stockId;
    }

    public Integer getOrderId() {
        return orderId;
    }

    public Integer getStockId() {
        return stockId;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof OrderStockId other)) {
            return false;
        }
        return Objects.equals(orderId, other.orderId) && Objects.equals(stockId, other.stockId);
    }

    @Override
    public int hashCode() {
        return Objects.hash(orderId, stockId);
    }
}
