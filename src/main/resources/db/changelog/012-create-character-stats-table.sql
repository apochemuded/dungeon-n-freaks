-- changeset apochemuded:012-create-character-stats
CREATE TABLE character_stats (
    id BIGINT NOT NULL AUTO_INCREMENT,
    character_id BIGINT NOT NULL,
    strength INT,
    dexterity INT,
    constitution INT,
    intelligence INT,
    wisdom INT,
    charisma INT,

    CONSTRAINT pk_character_stats PRIMARY KEY (id),

    CONSTRAINT fk_char_stats_char
        FOREIGN KEY (character_id)
        REFERENCES characters (id),

    CONSTRAINT uk_stats_char_id
        UNIQUE (character_id)
);
