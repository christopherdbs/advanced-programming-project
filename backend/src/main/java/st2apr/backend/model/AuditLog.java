package st2apr.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;
import java.time.Instant;

@Entity
@Table(name = "audit_logs", schema = "monitoring")
public class AuditLog {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "log_id")
    private Integer id;

    @Column(name = "log_date", nullable = false, updatable = false)
    private Instant logDate;

    @Column(name = "action", nullable = false, updatable = false, length = 80)
    private String action;

    @Column(name = "details", updatable = false, length = 500)
    private String details;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "performed_by", nullable = false, updatable = false)
    private User performedBy;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "target_user_id", updatable = false)
    private User targetUser;

    protected AuditLog() {
    }

    public AuditLog(User performedBy, String action, User targetUser, String details) {
        this.performedBy = performedBy;
        this.action = action;
        this.targetUser = targetUser;
        this.details = details;
    }

    @PrePersist
    void onCreate() {
        logDate = Instant.now();
    }

    public Integer getId() {
        return id;
    }

    public Instant getLogDate() {
        return logDate;
    }

    public String getAction() {
        return action;
    }

    public String getDetails() {
        return details;
    }

    public User getPerformedBy() {
        return performedBy;
    }

    public User getTargetUser() {
        return targetUser;
    }
}
