-- changeset apochemuded:010-create-character-templates
CREATE TABLE character_templates (
    id BIGINT NOT NULL AUTO_INCREMENT,
    owner_id BIGINT NOT NULL,
    name VARCHAR(100),
    rule_version_id BIGINT NOT NULL,
    race VARCHAR(100),
    character_class VARCHAR(100),
    level INT,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),

    CONSTRAINT pk_char_templates PRIMARY KEY (id),

    CONSTRAINT fk_templates_users
        FOREIGN KEY (owner_id)
        REFERENCES users (id),

    CONSTRAINT fk_templates_rule
        FOREIGN KEY (rule_version_id)
        REFERENCES rule_versions (id)
);
