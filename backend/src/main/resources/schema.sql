DROP DATABASE IF EXISTS aimeetdb;
CREATE DATABASE aimeetdb;
USE aimeetdb;

CREATE TABLE users (
  user_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  provider_id VARCHAR(100) NOT NULL COMMENT '제공자에서 받은 고유 ID',
  email VARCHAR(255) NOT NULL UNIQUE,
  nickname VARCHAR(50) NOT NULL COMMENT '사용자 별명',
  gender ENUM ('MALE', 'FEMALE') COMMENT '성별 (남성, 여성)',
  birth DATE COMMENT '생년월일',
  profile_image VARCHAR(500) COMMENT '프로필 이미지 URL',
  is_del BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE teams (
  team_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL COMMENT '그룹 이름',
  leader_id BIGINT NOT NULL COMMENT '팀장 (users.user_id)',
  category ENUM ('SELF-DEV', 'HOBBY', 'BUSINESS', 'SOCIAL') NOT NULL COMMENT '그룹 카테고리',
  description TEXT COMMENT '그룹 설명',
  profile_image VARCHAR(500) COMMENT '그룹 대표 이미지 URL',
  max_members INT DEFAULT 20 COMMENT '최대 멤버 수',
  locked BOOLEAN DEFAULT FALSE COMMENT '잠금 여부 (FALSE: 안잠금, TRUE: 잠금)',
  admin_locked BOOLEAN DEFAULT FALSE COMMENT "팀장이 잠궜는지 여부",
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (leader_id) REFERENCES users(user_id)
);

CREATE TABLE team_members (
  team_member_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  team_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,
  status ENUM('PENDING', 'ACCEPTED') NOT NULL COMMENT 'PENDING, ACCEPTED',
  joined_at TIMESTAMP DEFAULT NULL COMMENT '그룹 수락 후 참여일',
  FOREIGN KEY (team_id) REFERENCES teams(team_id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
  UNIQUE KEY uq_team_user (team_id, user_id)
); 