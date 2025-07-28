-- Users 더미 데이터 (20명)
INSERT INTO users (user_id, provider_id, email, nickname, gender, birth, profile_image, is_del) VALUES
(1, 'google_1', 'user1@gmail.com', '김철수', 'MALE', '1990-01-15', 'https://example.com/profile1.jpg', false),
(2, 'google_2', 'user2@gmail.com', '이영희', 'FEMALE', '1992-03-20', 'https://example.com/profile2.jpg', false),
(3, 'google_3', 'user3@gmail.com', '박민수', 'MALE', '1988-07-10', 'https://example.com/profile3.jpg', false),
(4, 'google_4', 'user4@gmail.com', '정다운', 'FEMALE', '1995-11-25', 'https://example.com/profile4.jpg', false),
(5, 'google_5', 'user5@gmail.com', '강지훈', 'MALE', '1993-09-05', 'https://example.com/profile5.jpg', false),
(6, 'google_6', 'user6@gmail.com', '윤서연', 'FEMALE', '1991-04-30', 'https://example.com/profile6.jpg', false),
(7, 'google_7', 'user7@gmail.com', '임현우', 'MALE', '1994-12-15', 'https://example.com/profile7.jpg', false),
(8, 'google_8', 'user8@gmail.com', '한미라', 'FEMALE', '1989-06-20', 'https://example.com/profile8.jpg', false),
(9, 'google_9', 'user9@gmail.com', '송재민', 'MALE', '1996-02-28', 'https://example.com/profile9.jpg', false),
(10, 'google_10', 'user10@gmail.com', '조은영', 'FEMALE', '1987-08-12', 'https://example.com/profile10.jpg', false),
(11, 'google_11', 'user11@gmail.com', '백승호', 'MALE', '1992-10-08', 'https://example.com/profile11.jpg', false),
(12, 'google_12', 'user12@gmail.com', '신지은', 'FEMALE', '1993-05-17', 'https://example.com/profile12.jpg', false),
(13, 'google_13', 'user13@gmail.com', '권도현', 'MALE', '1990-03-22', 'https://example.com/profile13.jpg', false),
(14, 'google_14', 'user14@gmail.com', '황수민', 'FEMALE', '1994-09-14', 'https://example.com/profile14.jpg', false),
(15, 'google_15', 'user15@gmail.com', '류준호', 'MALE', '1991-07-29', 'https://example.com/profile15.jpg', false),
(16, 'google_16', 'user16@gmail.com', '문예진', 'FEMALE', '1988-12-03', 'https://example.com/profile16.jpg', false),
(17, 'google_17', 'user17@gmail.com', '양현석', 'MALE', '1995-01-19', 'https://example.com/profile17.jpg', false),
(18, 'google_18', 'user18@gmail.com', '최유라', 'FEMALE', '1993-11-11', 'https://example.com/profile18.jpg', false),
(19, 'google_19', 'user19@gmail.com', '장민준', 'MALE', '1989-04-25', 'https://example.com/profile19.jpg', false),
(20, 'google_20', 'user20@gmail.com', '구혜원', 'FEMALE', '1996-08-07', 'https://example.com/profile20.jpg', false);

-- Teams 더미 데이터 (3개)
INSERT INTO teams (team_id, name, leader_id, category, description, profile_image, max_members, locked, admin_locked) VALUES
(1, '스프링 스터디', 1, 'SELF-DEV', '스프링 부트와 JPA를 공부하는 스터디 그룹입니다.', 'https://example.com/team1.jpg', 15, false, false),
(2, '취미 사진반', 5, 'HOBBY', '사진 촬영과 편집을 함께 공부하는 모임입니다.', 'https://example.com/team2.jpg', 12, false, false),
(3, '프로젝트 A팀', 9, 'BUSINESS', '신규 프로젝트 개발을 위한 팀입니다.', 'https://example.com/team3.jpg', 10, false, false);

-- Team Members 더미 데이터 (각 팀당 약 10명)
-- 팀 1 멤버 (스프링 스터디)
INSERT INTO team_members (team_id, user_id, status, joined_at) VALUES
(1, 1, 'ACCEPTED', '2024-01-01 10:00:00'),  -- 팀장
(1, 2, 'ACCEPTED', '2024-01-02 11:00:00'),
(1, 3, 'ACCEPTED', '2024-01-03 12:00:00'),
(1, 4, 'ACCEPTED', '2024-01-04 13:00:00'),
(1, 5, 'ACCEPTED', '2024-01-05 14:00:00'),
(1, 6, 'ACCEPTED', '2024-01-06 15:00:00'),
(1, 7, 'PENDING', NULL),
(1, 8, 'PENDING', NULL),
(1, 9, 'PENDING', NULL),
(1, 10, 'PENDING', NULL);

-- 팀 2 멤버 (취미 사진반)
INSERT INTO team_members (team_id, user_id, status, joined_at) VALUES
(2, 5, 'ACCEPTED', '2024-01-01 10:00:00'),  -- 팀장
(2, 11, 'ACCEPTED', '2024-01-02 11:00:00'),
(2, 12, 'ACCEPTED', '2024-01-03 12:00:00'),
(2, 13, 'ACCEPTED', '2024-01-04 13:00:00'),
(2, 14, 'ACCEPTED', '2024-01-05 14:00:00'),
(2, 15, 'ACCEPTED', '2024-01-06 15:00:00'),
(2, 16, 'PENDING', NULL),
(2, 17, 'PENDING', NULL),
(2, 18, 'PENDING', NULL);

-- 팀 3 멤버 (프로젝트 A팀)
INSERT INTO team_members (team_id, user_id, status, joined_at) VALUES
(3, 9, 'ACCEPTED', '2024-01-01 10:00:00'),  -- 팀장
(3, 19, 'ACCEPTED', '2024-01-02 11:00:00'),
(3, 20, 'ACCEPTED', '2024-01-03 12:00:00'),
(3, 1, 'ACCEPTED', '2024-01-04 13:00:00'),
(3, 2, 'ACCEPTED', '2024-01-05 14:00:00'),
(3, 3, 'ACCEPTED', '2024-01-06 15:00:00'),
(3, 4, 'PENDING', NULL),
(3, 6, 'PENDING', NULL),
(3, 7, 'PENDING', NULL),
(3, 8, 'PENDING', NULL); 