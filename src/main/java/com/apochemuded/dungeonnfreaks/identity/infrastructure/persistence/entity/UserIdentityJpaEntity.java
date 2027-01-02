package com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "user_identities", uniqueConstraints = {
        @UniqueConstraint(name = "uk_user_identities_provider_external", columnNames = { "provider", "external_id" })
})
public class UserIdentityJpaEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private UserJpaEntity user;

    @Column(name = "provider", nullable = false, length = 32)
    private String provider;

    @Column(name = "external_id", nullable = false, length = 191)
    private String externalId;

    @Column(name = "created_at", insertable = false, updatable = false)
    private LocalDateTime createdAt;

    protected UserIdentityJpaEntity() {
    };

    public UserIdentityJpaEntity(UserJpaEntity user, String provider, String externalId) {
        this.user = user;
        this.provider = provider;
        this.externalId = externalId;
    }

    public Long getId() {
        return id;
    }

    public UserJpaEntity getUser() {
        return user;
    }

    public String getProvider() {
        return provider;
    }

    public String getExternalId() {
        return externalId;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
}
