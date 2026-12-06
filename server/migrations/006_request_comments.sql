CREATE TABLE IF NOT EXISTS request_comments (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  request_id BIGINT UNSIGNED NOT NULL,
  author_user_id BIGINT UNSIGNED NOT NULL,
  content TEXT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_request_comments_request_created (request_id, created_at, id),
  CONSTRAINT fk_request_comments_request FOREIGN KEY (request_id)
    REFERENCES requests (id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_request_comments_author FOREIGN KEY (author_user_id)
    REFERENCES users (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

ALTER TABLE notifications
  MODIFY COLUMN kind ENUM(
    'new_request',
    'status_changed',
    'assigned',
    'assessment_updated',
    'comment_added'
  ) NOT NULL;
