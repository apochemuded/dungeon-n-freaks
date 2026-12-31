-- chageset apochemuded:004-create-rule-versions
CREATE TABLE rule_versions (
    id BIGINT NOT NULL AUTO_INCREMENT,
    system_id BIGINT NOT NULL,
    version VARCHAR(30) NOT NULL,
    source_name VARCHAR(150) NOT NULL,

    CONSTRAINT pk_rule_versionis PRIMARY KEY (id),

    CONSTRAINT uk_system_id_version
        UNIQUE (system_id, version)
);
