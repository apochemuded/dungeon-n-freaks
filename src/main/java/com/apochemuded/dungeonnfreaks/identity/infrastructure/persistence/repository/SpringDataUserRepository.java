package com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.repository;

import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.entity.UserJpaEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface SpringDataUserRepository extends JpaRepository<UserJpaEntity, Long> {
}
