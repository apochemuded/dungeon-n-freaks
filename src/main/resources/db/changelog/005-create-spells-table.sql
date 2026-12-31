-- changeset apochemuded:005-create-spells
CREATE TABLE spells (
    id BIGINT NOT NULL AUTO_INCREMENT,
    code VARCHAR(100) NOT NULL,
    name VARCHAR(150) NOT NULL,

    CONSTRAINT pk_spells PRIMARY KEY (id),

    CONSTRAINT uk_code
        UNIQUE (code)
);
