ALTER TABLE requests
  ADD COLUMN deleted_at DATETIME NULL,
  ADD COLUMN deleted_by_user_id BIGINT UNSIGNED NULL;

ALTER TABLE requests
  ADD KEY idx_requests_deleted_created (deleted_at, created_at);

ALTER TABLE requests
  ADD CONSTRAINT fk_requests_deleted_by FOREIGN KEY (deleted_by_user_id)
    REFERENCES users (id) ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE users
  ADD COLUMN profile_photo_data MEDIUMBLOB NULL,
  ADD COLUMN profile_photo_type ENUM('image/jpeg', 'image/png', 'image/webp') NULL;

ALTER TABLE technicians
  ADD COLUMN photo_data MEDIUMBLOB NULL,
  ADD COLUMN photo_type ENUM('image/jpeg', 'image/png', 'image/webp') NULL;
