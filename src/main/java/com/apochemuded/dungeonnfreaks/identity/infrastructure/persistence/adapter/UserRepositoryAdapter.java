package com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.adapter;

import com.apochemuded.dungeonnfreaks.identity.application.port.out.UserRepository;
import com.apochemuded.dungeonnfreaks.identity.domain.User;
import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.entity.UserJpaEntity;
import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.mapper.UserPersistenceMapper;
import com.apochemuded.dungeonnfreaks.identity.infrastructure.persistence.repository.SpringDataUserRepository;

import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;

@Repository
public class UserRepositoryAdapter implements UserRepository {
    private final SpringDataUserRepository repository;
    private final UserPersistenceMapper mapper;

    public UserRepositoryAdapter(
            SpringDataUserRepository repository,
            UserPersistenceMapper mapper) {
        this.repository = repository;
        this.mapper = mapper;
    }

    @Override
    @Transactional
    public User save(User user) {
        UserJpaEntity entity = mapper.toEntity(user);

        UserJpaEntity savedEntity = repository.saveAndFlush(entity);

        return mapper.toDomain(savedEntity);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<User> findById(Long id) {
        return repository.findById(id)
                .map(mapper::toDomain);
    }
}
