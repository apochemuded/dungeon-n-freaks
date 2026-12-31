-- changeset apochemuded:003-create-rule-system
CREATE TABLE rule_systems (
    id BIGINT NOT NULL AUTO_INCREMENT,
    code VARCHAR(30) NOT NULL,
    name VARCHAR(100) NOT NULL,

    CONSTRAINT pk_rule_system PRIMARY KEY (id),

    CONSTRAINT uk_rule_system_code
        UNIQUE (code)
);
