-- changeset apochemuded:011-create-characters
CREATE TABLE characters (
    id BIGINT NOT NULL AUTO_INCREMENT,
    template_id BIGINT NULL,
    campaign_id BIGINT NOT NULL,
    owner_id BIGINT NOT NULL,
    name VARCHAR(100),
    race VARCHAR(100),
    character_class VARCHAR(100),
    level INT,
    experience INT,
    current_hp INT,
    max_hp INT,
    armor_class INT,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),

    CONSTRAINT pk_characters PRIMARY KEY (id),

    CONSTRAINT fk_characters_template
        FOREIGN KEY (template_id)
        REFERENCES character_templates (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_characters_campaign
        FOREIGN KEY (campaign_id)
        REFERENCES campaigns (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_characters_user
        FOREIGN KEY (owner_id)
        REFERENCES users (id)
        ON DELETE CASCADE
);
