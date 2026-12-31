-- changeset apochemuded:008-create-campaign-members
CREATE TABLE campaign_members (
    id BIGINT NOT NULL AUTO_INCREMENT,
    campaing_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    role VARCHAR(20) NOT NULL,
    joined_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),

    CONSTRAINT pk_campaign_members PRIMARY KEY (id),

    CONSTRAINT fk_members_campaing
        FOREIGN KEY (campaing_id)
        REFERENCES campaigns (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_members_user
        FOREIGN KEY (user_id)
        REFERENCES users (id)
        ON DELETE CASCADE,

    CONSTRAINT uk_members_campaing_user
        UNIQUE (campaing_id, user_id),

    CONSTRAINT chk_role CHECK (role IN ('DM', 'PLAYER'))
);
