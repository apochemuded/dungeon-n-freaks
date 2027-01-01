package com.apochemuded.dungeonnfreaks.identity.application.port.out;

import com.apochemuded.dungeonnfreaks.identity.domain.User;
import java.util.Optional;

public interface UserRepository {
    User save(User user);

    Optional<User> findById(Long id);
}
