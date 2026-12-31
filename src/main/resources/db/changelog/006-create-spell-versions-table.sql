-- changeset apochemuded:006-create-spell-versions
CREATE TABLE spell_versions (
    id BIGINT NOT NULL AUTO_INCREMENT,
    spell_id BIGINT NOT NULL,
    rule_version_id BIGINT NOT NULL,
    level INT,
    school VARCHAR(50),
    casting_time VARCHAR(100),
    range_description VARCHAR(100),
    duration VARCHAR(100),
    components JSON,
    description TEXT,

    CONSTRAINT pk_spell_versions PRIMARY KEY (id),

    CONSTRAINT fk_spell_versions_spell
        FOREIGN KEY (spell_id)
        REFERENCES spells (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_spell_versions_rule
        FOREIGN KEY (rule_version_id)
        REFERENCES rule_versions (id)
        ON DELETE CASCADE
);
