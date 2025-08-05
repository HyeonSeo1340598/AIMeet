
-- DROP DATABASE IF EXISTS aimeet;
-- CREATE DATABASE aimeet;
-- USE aimeet;

CREATE TABLE IF NOT EXISTS users (
  user_id BIGINT PRIMARY KEY AUTO_INCREMENT,

  -- provider 외래키로 변경
  provider_id VARCHAR(100) NOT NULL COMMENT '제공자에서 받은 고유 ID',

  -- 기본 정보
  email VARCHAR(255) NOT NULL UNIQUE,
  nickname VARCHAR(50) NOT NULL COMMENT '사용자 별명',
  gender ENUM ('MALE', 'FEMALE') COMMENT '성별 (남성, 여성)',
  birth DATE COMMENT '생년월일',
  profile_image VARCHAR(500) COMMENT '프로필 이미지 URL',
  is_del BOOLEAN NOT NULL DEFAULT FALSE,

  -- 시간 정보
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS teams (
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

  -- 외래키
  FOREIGN KEY (leader_id) REFERENCES users(user_id)
);

CREATE TABLE IF NOT EXISTS team_members (
  team_member_id BIGINT PRIMARY KEY AUTO_INCREMENT,

  team_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,

  status ENUM('PENDING', 'ACCEPTED') NOT NULL COMMENT 'PENDING, ACCEPTED',
  joined_at TIMESTAMP DEFAULT NULL COMMENT '그룹 수락 후 참여일',

  -- 제약 조건
  FOREIGN KEY (team_id) REFERENCES teams(team_id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
  UNIQUE KEY uq_team_user (team_id, user_id) -- 중복 가입 방지
);

CREATE TABLE IF NOT EXISTS meeting (
  meeting_id BIGINT PRIMARY KEY AUTO_INCREMENT,

  creator_id BIGINT NOT NULL COMMENT '회의 생성한 user_id',
  team_id BIGINT NOT NULL COMMENT '회의가 속한 그룹 ID',
  title VARCHAR(200) NOT NULL COMMENT '회의 제목',
  is_recording BOOLEAN NOT NULL DEFAULT FALSE COMMENT '녹음 중인지 여부 / 녹음중 : true / 녹음중이지 않음 : false',

  start_time TIMESTAMP NOT NULL COMMENT '회의 시작 시간',
  end_time TIMESTAMP NOT NULL COMMENT '회의 종료 시간',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '회의 등록 시간',

  summary TEXT COMMENT '회의 요약 내용 (AI 자동 요약 등)',

  -- 외래키
  FOREIGN KEY (team_id) REFERENCES teams(team_id) ON DELETE CASCADE,
  FOREIGN KEY (creator_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS attendance (
  attendance_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  team_id BIGINT NOT NULL,
  meeting_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,
  attendance_status ENUM('PRESENT', 'LATE'),

  UNIQUE KEY uq_meeting_user (meeting_id, user_id),
  FOREIGN KEY (team_id) REFERENCES teams(team_id) ON DELETE CASCADE,
  FOREIGN KEY (meeting_id) REFERENCES meeting(meeting_id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS attendance_log (
  log_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  meeting_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,
  joined_at TIMESTAMP NOT NULL,
  left_at TIMESTAMP DEFAULT NULL,

  FOREIGN KEY (meeting_id) REFERENCES meeting(meeting_id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE email_notification (
  email_notification_id BIGINT PRIMARY KEY AUTO_INCREMENT,

  user_id BIGINT NOT NULL,
  meeting_id BIGINT NOT NULL,

  event_time TIMESTAMP NOT NULL COMMENT '예정된 화상회의 시간',
  notify_time TIMESTAMP NOT NULL COMMENT '알림 발송 예정 시간',
  is_sent BOOLEAN DEFAULT FALSE COMMENT '발송 여부 (기본값: false)',

  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  -- 외래키
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
  FOREIGN KEY (meeting_id) REFERENCES meeting(meeting_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS notification (
  notification_id BIGINT PRIMARY KEY AUTO_INCREMENT,

  receiver_id BIGINT NOT NULL COMMENT '알림을 받을 사용자 ID',
    type ENUM(
    'REQUEST_JOIN',            -- 팀 가입 요청
    'JOIN_APPROVE',            -- 팀 가입 수락
    'JOIN_REJECT',             -- 팀 가입 거절
    'KICKED_FROM_TEAM',        -- 팀에서 강제 탈퇴됨
    'LEADER_CHANGED',          -- 팀장 변경
    'MEETING_REMINDER'         -- 회의 시작 5분 전
  ) NOT NULL COMMENT '알림 유형',
  message VARCHAR(500) NOT NULL COMMENT '알림 메시지 내용',
  is_read BOOLEAN DEFAULT FALSE COMMENT '읽음 여부',

  team_id BIGINT DEFAULT NULL COMMENT '관련된 팀',
  meeting_id BIGINT DEFAULT NULL COMMENT '회의 관련 알림인 경우',
  sender_id BIGINT DEFAULT NULL COMMENT '알림을 보낸 사용자 ID',

  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

  FOREIGN KEY (receiver_id) REFERENCES users(user_id) ON DELETE CASCADE,
  FOREIGN KEY (team_id) REFERENCES teams(team_id) ON DELETE SET NULL,
  FOREIGN KEY (sender_id) REFERENCES users(user_id) ON DELETE SET NULL,
  FOREIGN KEY (meeting_id) REFERENCES meeting(meeting_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS meeting_files (
  file_id BIGINT PRIMARY KEY AUTO_INCREMENT,

  user_id BIGINT NOT NULL COMMENT '업로드한 사용자 ID',
  meeting_id BIGINT NOT NULL COMMENT '해당 파일이 연결된 회의 ID',

  file_name VARCHAR(255) NOT NULL COMMENT '업로드한 파일명',
  file_path VARCHAR(500) NOT NULL COMMENT '저장 경로 또는 접근 URL',
  upload_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '파일 업로드 시간',

  -- 외래키
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
  FOREIGN KEY (meeting_id) REFERENCES meeting(meeting_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS stt_logs (
  log_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  meeting_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,
  stt_text TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '수신 시간',

  -- 인덱싱 (정렬/조회용)
  -- INDEX idx_meeting_user_time (meeting_id, user_id, created_at),

  FOREIGN KEY (meeting_id) REFERENCES meeting(meeting_id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);