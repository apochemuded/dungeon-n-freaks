package com.apochemuded.dungeonnfreaks.identity.domain;

import java.time.LocalDateTime;

public class UserIdentity {
    private Long id;
    private Long userId;
    private String provider;
    private String externalId;
    private LocalDateTime createdAt;

    public UserIdentity(Long id, Long userId, String provider, String externalId, LocalDateTime createdAt) {
        this.id = id;
        this.userId = userId;
        this.provider = provider;
        this.externalId = externalId;
        this.createdAt = createdAt;
    }

    public Long getId() {
        return id;
    }

    public Long getUserId() {
        return userId;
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
