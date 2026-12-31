-- changeset apochemuded:007-create-campaings
CREATE TABLE campaigns (
    id BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT NULL,
    owner_id BIGINT NOT NULL,
    rule_version_id BIGINT NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),

    CONSTRAINT pk_campaigns PRIMARY KEY (id),

    CONSTRAINT fk_campaigns_user
        FOREIGN KEY (owner_id)
        REFERENCES users (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_campaings_rule_version
        FOREIGN KEY (rule_version_id)
        REFERENCES rule_versions (id)
        ON DELETE CASCADE
);
