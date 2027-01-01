package com.apochemuded.dungeonnfreaks.identity.application.port.out;

import com.apochemuded.dungeonnfreaks.identity.domain.UserIdentity;
import java.util.Optional;

public interface UserIdentityRepository {
    UserIdentity save(UserIdentity userIdentity);

    Optional<UserIdentity> findByProviderAndExternalId(String provider, String externalId);

    boolean existsByProviderAndExternalId(String provider, String externalId);
}
