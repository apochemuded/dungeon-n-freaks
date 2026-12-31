-- changeset apochemuded:013-create-character-spells
CREATE TABLE character_spells (
    id BIGINT NOT NULL AUTO_INCREMENT,
    character_id BIGINT NOT NULL,
    spell_version_id BIGINT NOT NULL,
    is_prepared BOOLEAN,
    source VARCHAR(50),

    CONSTRAINT pk_character_spells PRIMARY KEY (id),

    CONSTRAINT fk_spells_char
        FOREIGN KEY (character_id)
        REFERENCES characters (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_spells_version
        FOREIGN KEY (spell_version_id)
        REFERENCES spell_versions (id)
        ON DELETE CASCADE,

    CONSTRAINT uk_char_spell_versioni
        UNIQUE (character_id, spell_version_id)
);
