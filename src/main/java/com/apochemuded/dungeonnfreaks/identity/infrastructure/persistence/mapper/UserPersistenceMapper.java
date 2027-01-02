package com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.mapper;

import com.apochemuded.dungeonnfreaks.identity.domain.User;
import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.entity.UserJpaEntity;
import com.apochemuded.dungeonnfreaks.identity.domain.UserIdentity;
import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.entity.UserIdentityJpaEntity;
import org.springframework.stereotype.Component;

@Component
public class UserPersistenceMapper {
    public User toDomain(UserJpaEntity entity) {
        return new User(
                entity.getId(),
                entity.getUserName(),
                entity.getDisplayName(),
                entity.getCreatedAt(),
                entity.getUpdatedAt());
    }

    public UserJpaEntity toEntity(User user) {
        return new UserJpaEntity(
                user.getUsername(),
                user.getDisplayName());
    }

    public UserIdentity toDomain(UserIdentityJpaEntity entity) {
        return new UserIdentity(
                entity.getId(),
                entity.getUser().getId(),
                entity.getProvider(),
                entity.getExternalId(),
                entity.getCreatedAt());
    }
}
