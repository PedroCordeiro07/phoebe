package br.com.phoebe.model;

import br.com.phoebe.model.enums.InsightStatus;
import br.com.phoebe.model.enums.InsightUrgency;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "insights")
public class Insight {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id")
    private UUID id;

    @NotBlank(message = "Title is mandatory!")
    @Size(max = 100)
    @Column(name = "title", nullable = false,  length = 100)
    private String title;

    @NotBlank(message = "Description is mandatory!")
    @Column(name = "description", columnDefinition = "TEXT", nullable = false)
    private String description;

    @NotNull(message = "Urgency level is mandatory!")
    @Enumerated(EnumType.STRING)
    @Column(name = "urgency", nullable = false)
    private InsightUrgency urgency;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false)
    private InsightStatus status = InsightStatus.PENDING;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @UpdateTimestamp
    @Column(name = "updated_at", insertable = false)
    private Instant updatedAt;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    public UUID getId() {
        return id;
    }
    public void setTitle(String title) {
        this.title = title;
    }
    public String getTitle() {
        return title;
    }
    public void setDescription(String description) {
        this.description = description;
    }
    public String getDescription() {
        return description;
    }
    public void setCreatedAt(Instant createdAt) {
        this.createdAt = createdAt;
    }
    public Instant getCreatedAt() {
        return createdAt;
    }
    public void setUpdatedAt(Instant updatedAt) {
        this.updatedAt = updatedAt;
    }
    public Instant getUpdatedAt() {
        return updatedAt;
    }
    public void setStatus(InsightStatus status) {
        this.status = status;
    }
    public InsightStatus getStatus() {
        return status;
    }
    public void setUrgency(InsightUrgency urgency) {
        this.urgency = urgency;
    }
    public InsightUrgency getUrgency() {
        return urgency;
    }
    public void setUser(User user) {
        this.user = user;
    }
    public User getUser() {
        return user;
    }
}
