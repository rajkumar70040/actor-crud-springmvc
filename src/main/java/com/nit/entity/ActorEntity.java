package com.nit.entity;

import java.time.LocalDateTime;

import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import jakarta.persistence.*;

import lombok.*;

@Entity
@Table(name = "JPA_ACTOR_TAB1")
@Data
@NoArgsConstructor
@AllArgsConstructor
@RequiredArgsConstructor
public class ActorEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "gen1")
    @SequenceGenerator(name = "gen1", sequenceName = "AID_SEQ", initialValue = 100, allocationSize = 1)
    @Column(name = "ACTOR_ID")
    private Integer aid;

    @NonNull
    @Column(name = "ACTOR_NAME", length = 30, nullable = false)
    private String aname;

    @NonNull
    @Column(name = "ACTOR_ADDRS", length = 30, nullable = false)
    private String addrs;

    @NonNull
    @Column(name = "ACTOR_CATEGORY", length = 30, nullable = false)
    private String category;

    @NonNull
    @Column(name = "ACTOR_FEE", nullable = false)
    private Float fee;

    // Audit Info
    @CreationTimestamp
    @Column(name = "CREATED_ON", updatable = false)
    private LocalDateTime createdOn;

    @UpdateTimestamp
    @Column(name = "UPDATED_ON")
    private LocalDateTime updatedOn;

    @Version
    @Column(name = "UPDATE_COUNT")
    private Integer updateCount;

    @Column(name = "CREATED_BY", length = 30)
    private String createdBy;

    @Column(name = "UPDATED_BY", length = 30)
    private String updatedBy;

    @Column(name = "ACTIVE_SW", length = 30)
    private String active_SW = "active";
}
