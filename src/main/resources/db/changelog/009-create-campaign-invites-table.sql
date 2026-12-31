-- changeset apochemuded:010-create-campaign-invite
CREATE TABLE campaign_invite (
    id BIGINT NOT NULL AUTO_INCREMENT,
    campaign_id BIGINT NOT NULL,
    token_hash VARCHAR(128) NOT NULL,
    expires_at DATETIME(6) NOT NULL DEFAULT (CURRENT_TIMESTAMP(6) + INTERVAL 1 WEEK),
    max_uses INT NULL,
    uses_count INT NOT NULL,
    created_by BIGINT NOT NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),

    CONSTRAINT pk_campagin_invites PRIMARY KEY (id),
   
    CONSTRAINT fk_invite_campaign
        FOREIGN KEY(campaign_id) 
        REFERENCES campaigns(id)
        ON DELETE CASCADE, 

    CONSTRAINT uk_invite_token_hash
        UNIQUE (token_hash)
);
