package com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.adapter;

import com.apochemuded.dungeonnfreaks.identity.application.port.out.UserIdentityRepository;
import com.apochemuded.dungeonnfreaks.identity.domain.UserIdentity;
import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.entity.UserIdentityJpaEntity;
import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.entity.UserJpaEntity;
import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.mapper.UserPersistenceMapper;
import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.repository.SpringDataUserIdentityRepository;
import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.repository.SpringDataUserRepository;

import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;

@Repository
public class UserIdentityRepositoryAdapter implements UserIdentityRepository {
    private final SpringDataUserIdentityRepository identityRepository;
    private final SpringDataUserRepository userRepository;
    private final UserPersistenceMapper mapper;

    public UserIdentityRepositoryAdapter(
            SpringDataUserIdentityRepository identityRepository,
            SpringDataUserRepository userRepository,
            UserPersistenceMapper mapper) {
        this.identityRepository = identityRepository;
        this.userRepository = userRepository;
        this.mapper = mapper;
    }

    @Override
    @Transactional
    public UserIdentity save(UserIdentity userIdentity) {
        UserJpaEntity user = userRepository.findById(userIdentity.getUserId())
                .orElseThrow(() -> new IllegalArgumentException(
                        "User not found: " + userIdentity.getUserId()));

        UserIdentityJpaEntity entity = new UserIdentityJpaEntity(
                user,
                userIdentity.getProvider(),
                userIdentity.getExternalId());

        UserIdentityJpaEntity savedEntity = identityRepository.saveAndFlush(entity);

        return mapper.toDomain(savedEntity);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<UserIdentity> findByProviderAndExternalId(
            String provider,
            String externalId) {
        return identityRepository
                .findByProviderAndExternalId(provider, externalId)
                .map(mapper::toDomain);
    }

    @Override
    @Transactional(readOnly = true)
    public boolean existsByProviderAndExternalId(
            String provider,
            String externalId) {
        return identityRepository.existsByProviderAndExternalId(
                provider,
                externalId);
    }
}
