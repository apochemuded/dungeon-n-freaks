-- changeset apochemuded:014-create-dice-rolls
CREATE TABLE dice_rolls (
    id BIGINT NOT NULL AUTO_INCREMENT,
    campaign_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    character_id BIGINT NOT NULL,
    expression VARCHAR(100),
    result INT,
    details JSON,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),

    CONSTRAINT pk_dice_rolls PRIMARY KEY (id),

    CONSTRAINT fk_roll_campaign
        FOREIGN KEY (campaign_id)
        REFERENCES campaigns (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_roll_user
        FOREIGN KEY (user_id)
        REFERENCES users (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_roll_char
        FOREIGN KEY (character_id)
        REFERENCES characters (id)
        ON DELETE CASCADE
);
