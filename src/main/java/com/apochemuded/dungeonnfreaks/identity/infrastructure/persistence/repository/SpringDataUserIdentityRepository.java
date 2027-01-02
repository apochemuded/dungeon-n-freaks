package com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.repository;

import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.entity.UserIdentityJpaEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface SpringDataUserIdentityRepository extends JpaRepository<UserIdentityJpaEntity, Long> {
    Optional<UserIdentityJpaEntity> findByProviderAndExternalId(String provider, String externalId);

    boolean existsByProviderAndExternalId(String provider, String externalId);
}
