-- =============================================================
-- 오븐로드(OvenRoad) 데이터베이스 백업 파일
-- =============================================================
-- 이 파일은 MySQL Workbench에서 내보낸(Export) "덤프 파일"이야
-- 이 파일을 실행하면 데이터베이스의 테이블과 데이터가 전부 만들어져!
--
-- 총 21개 테이블이 들어있어:
--   1) user           - 회원 정보 (이름, 닉네임, 이메일 등)
--   2) courses         - 코스 (빵지순례 코스)
--   3) course_like     - 코스 좋아요 (누가 어떤 코스를 좋아했는지)
--   4) course_scrap    - 코스 스크랩 (누가 어떤 코스를 저장했는지)
--   5) course_place    - 코스에 포함된 장소 (코스 안에 어떤 빵집이 있는지)
--   6) course_comment  - 코스 댓글
--   7) draft_course    - 임시저장 코스 (아직 완성 안 된 코스)
--   8) places          - 장소 정보 (빵집 이름, 주소, 위도/경도)
--   9) place_category  - 장소 카테고리 (베이커리, 카페 등)
--  10) place_image     - 장소 사진
--  11) place_menu      - 장소 메뉴 (빵 이름, 가격)
--  12) place_review    - 장소 리뷰 (별점, 후기)
--  13) board           - 게시판 글
--  14) board_comment   - 게시판 댓글
--  15) board_image     - 게시판 첨부 이미지
--  16) board_like      - 게시판 좋아요
--  17) notice          - 공지사항
--  18) faq             - 자주 묻는 질문
--  19) question        - 1:1 문의
--  20) answer          - 1:1 문의 답변
--  21) event           - 이벤트
-- =============================================================

-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: ovenroad
-- ------------------------------------------------------
-- Server version	8.0.45

-- ↓↓↓ 아래는 "초기 설정"을 저장하고 바꾸는 부분이야 ↓↓↓
-- 나중에 파일 맨 아래에서 원래대로 되돌려줘!
-- (한글이 깨지지 않게 utf8mb4로 설정하고, 시간대 맞추고, 제약조건 체크를 잠시 꺼두는 거야)

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;       -- 기존 문자셋 설정을 백업해둬
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;     -- 기존 결과 문자셋을 백업해둬
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;       -- 기존 정렬 규칙을 백업해둬
/*!50503 SET NAMES utf8mb4 */;                                          -- 한글/이모지가 깨지지 않도록 utf8mb4 사용!
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;                            -- 기존 시간대를 백업해둬
/*!40103 SET TIME_ZONE='+00:00' */;                                    -- 시간대를 UTC(세계 표준시)로 맞춰
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;  -- 중복 체크를 잠시 꺼 (데이터 넣을 때 빠르게 하려고)
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */; -- 외래키(FK) 체크를 잠시 꺼 (테이블 순서 상관없이 만들 수 있게)
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */; -- AUTO_INCREMENT가 0도 허용하게 설정
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;               -- 경고 메시지를 안 보여주게 설정

-- =============================================================
-- [테이블 1] answer - 1:1 문의 답변 테이블
-- 사용자가 질문(question)을 올리면, 관리자가 답변을 달아주는 테이블이야
-- =============================================================

DROP TABLE IF EXISTS `answer`;  -- 이미 answer 테이블이 있으면 삭제하고 새로 만들어!
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `answer` (
  `ANSWER_NUM` int NOT NULL AUTO_INCREMENT,                -- 답변 번호 (자동으로 1, 2, 3... 올라가는 고유 번호)
  `QUESTION_NUM` int NOT NULL,                             -- 어떤 질문에 대한 답변인지 (question 테이블의 번호)
  `USER_NUM` int NOT NULL,                                 -- 답변을 쓴 사람 번호 (user 테이블의 번호)
  `CONTENT` text COLLATE utf8mb4_unicode_ci,               -- 답변 내용 (긴 글도 넣을 수 있는 text 타입)
  `CREATED_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP, -- 답변 작성 시간 (안 넣으면 지금 시간이 자동으로 들어가!)
  PRIMARY KEY (`ANSWER_NUM`),                              -- 기본키: ANSWER_NUM이 이 테이블의 대장 번호야
  KEY `QUESTION_NUM` (`QUESTION_NUM`),                     -- 인덱스: 질문 번호로 빠르게 검색할 수 있게 해줘
  KEY `USER_NUM` (`USER_NUM`),                             -- 인덱스: 사용자 번호로 빠르게 검색할 수 있게 해줘
  CONSTRAINT `answer_ibfk_1` FOREIGN KEY (`QUESTION_NUM`) REFERENCES `question` (`QUESTION_NUM`) ON DELETE CASCADE,
    -- 외래키: QUESTION_NUM은 question 테이블의 QUESTION_NUM을 가리켜! 질문이 삭제되면 답변도 같이 삭제돼(CASCADE)
  CONSTRAINT `answer_ibfk_2` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`) ON DELETE CASCADE
    -- 외래키: USER_NUM은 user 테이블의 USER_NUM을 가리켜! 회원이 삭제되면 답변도 같이 삭제돼
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
  -- InnoDB: MySQL의 기본 엔진 (외래키, 트랜잭션 지원!)
  -- utf8mb4_unicode_ci: 한글, 이모지 다 저장할 수 있는 문자셋
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ answer 테이블에 데이터 넣기 (지금은 답변 데이터가 없어서 비어있어!)
-- LOCK/UNLOCK: 데이터 넣는 동안 다른 사람이 못 건드리게 잠그고, 다 넣으면 풀어줘

LOCK TABLES `answer` WRITE;
/*!40000 ALTER TABLE `answer` DISABLE KEYS */;
/*!40000 ALTER TABLE `answer` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 2] board - 게시판 테이블
-- 자유게시판, 추천, 질문 등 커뮤니티 글을 저장하는 테이블이야
-- =============================================================

DROP TABLE IF EXISTS `board`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `board` (
  `BOARD_NUM` int NOT NULL AUTO_INCREMENT,                        -- 게시글 번호 (자동 증가)
  `USER_NUM` int NOT NULL,                                        -- 글 쓴 사람 번호
  `CATEGORY` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,     -- 카테고리 (자유, 추천, 질문 등)
  `TITLE` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,       -- 글 제목 (최대 100글자)
  `CONTENT` text COLLATE utf8mb4_unicode_ci NOT NULL,             -- 글 내용
  `VIEWS` int DEFAULT '0',                                        -- 조회수 (처음엔 0)
  `CREATED_TIME` datetime DEFAULT CURRENT_TIMESTAMP,              -- 작성 시간
  PRIMARY KEY (`BOARD_NUM`),
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `board_ibfk_1` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`)
    -- 외래키: 글 쓴 사람은 user 테이블에 있는 회원이어야 해!
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
  -- AUTO_INCREMENT=25: 다음에 글을 쓰면 번호가 25번부터 시작해
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ board 테이블에 데이터 넣기 (게시판 글 10개가 들어있어!)

LOCK TABLES `board` WRITE;
/*!40000 ALTER TABLE `board` DISABLE KEYS */;
INSERT INTO `board` VALUES (15,6,'자유','망원동 빵지순례 다녀왔어요!','주말에 친구랑 망원동 빵집 투어 했는데 진짜 최고였어요! 두두리두팡에서 크루아상 먹고, 구미가당에서 앙버터 먹고, 고드니에서 소금빵까지... 배터지게 먹고 왔습니다 ㅎㅎ 다음엔 연남동 코스로 가볼 예정이에요!',8,'2026-03-24 22:59:10'),(16,6,'추천','크루아상 좋아하는 사람 여기 꼭 가보세요','크레미엘이라는 곳인데 서초구에 있어요. 크루아상이 진짜 겉바속촉 그 자체... 특히 아몬드 크루아상이 미쳤어요. 줄 서서 먹을 가치 있습니다. 오픈런 필수!',3,'2026-03-24 22:59:10'),(17,6,'자유','혼자 빵지순례 하는 사람 있나요?','저는 주로 혼자 빵집 투어 다니는데요, 혼자 가도 괜찮은 분위기 좋은 빵집 추천해주세요! 요즘 마포구 쪽 많이 다니고 있어요.',0,'2026-03-24 22:59:10'),(18,6,'추천','나폴레옹과자점 꼭 가보세요 (성북구)','50년 넘은 전통 빵집인데 가격도 착하고 맛도 좋아요. 특히 나폴레옹 파이가 일품! 어르신들이 많이 오시는데 그만큼 검증된 맛이라는 뜻이겠죠? 서울 노포 빵집 중 원탑입니다.',3,'2026-03-24 22:59:10'),(19,6,'질문','강남 쪽 생일 케이크 추천해주세요','여자친구 생일인데 강남 근처에서 예쁘고 맛있는 케이크 살 수 있는 곳 있을까요? 예산은 5만원 정도 생각하고 있어요. 미리 예약해야 하는 곳이면 알려주세요!',1,'2026-03-24 22:59:10'),(20,6,'자유','빵지순례 코스 만들기 기능 너무 좋아요','오븐로드에서 코스 만들기 기능 써봤는데 진짜 편하네요! 지도에서 빵집 찾아서 바로 코스에 추가하고, 네이버 지도 길찾기까지 연동되니까 실제로 돌아다닐 때 엄청 편해요.',0,'2026-03-24 22:59:10'),(21,6,'추천','연남동 디저트 카페 BEST 3','1. 하유 연남본점 - 크림빵이 유명한데 진짜 맛있어요\n2. 몰리하우스 - 분위기 좋고 디저트 종류 다양\n3. 모뎐 - 인스타 감성 뿜뿜, 빵도 맛있음\n\n세 군데 다 걸어서 이동 가능해서 한번에 돌아보기 좋아요!',0,'2026-03-24 22:59:10'),(22,6,'질문','빵BTI 테스트 해보신 분?','오븐로드에서 빵BTI 테스트 했는데 저는 달콤한 빵 유형이 나왔어요 ㅋㅋ 다들 어떤 유형 나오셨나요? 추천 빵집도 괜찮던가요?',0,'2026-03-24 22:59:10'),(23,6,'자유','비 오는 날 빵집 가는 거 좋아하는 사람?','비 오는 날 따뜻한 빵 냄새 맡으면서 빵 고르는 거 진짜 행복하지 않나요... 오늘도 비 와서 동네 빵집 갔다가 식빵이랑 크루아상 사왔어요. 비 오는 날 빵집 추천도 받아요!',2,'2026-03-24 22:59:10'),(24,6,'추천','송파구 숨은 빵 맛집 발견했어요','트레스드라는 곳인데 석촌호수 근처에 있어요. 프랑스식 빵을 만드는데 바게트가 진짜 현지 수준이에요. 주말에 빨리 품절되니까 오전에 가세요! 르빵이랑 같이 돌면 송파 빵지순례 완성입니다.',0,'2026-03-24 22:59:10');
/*!40000 ALTER TABLE `board` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 3] board_comment - 게시판 댓글 테이블
-- 게시판 글에 달린 댓글을 저장해!
-- =============================================================

DROP TABLE IF EXISTS `board_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `board_comment` (
  `COMMENT_NUM` int NOT NULL AUTO_INCREMENT,                      -- 댓글 번호 (자동 증가)
  `BOARD_NUM` int NOT NULL,                                       -- 어떤 게시글에 달린 댓글인지
  `USER_NUM` int NOT NULL,                                        -- 댓글 쓴 사람 번호
  `CONTENT` text COLLATE utf8mb4_unicode_ci NOT NULL,             -- 댓글 내용
  `CREATED_TIME` datetime DEFAULT CURRENT_TIMESTAMP,              -- 댓글 작성 시간
  PRIMARY KEY (`COMMENT_NUM`),
  KEY `BOARD_NUM` (`BOARD_NUM`),
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `board_comment_ibfk_1` FOREIGN KEY (`BOARD_NUM`) REFERENCES `board` (`BOARD_NUM`),
  CONSTRAINT `board_comment_ibfk_2` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ board_comment 데이터 (지금은 댓글이 없어서 비어있어!)

LOCK TABLES `board_comment` WRITE;
/*!40000 ALTER TABLE `board_comment` DISABLE KEYS */;
/*!40000 ALTER TABLE `board_comment` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 4] board_image - 게시판 첨부 이미지 테이블
-- 게시판 글에 첨부한 사진을 저장해! (한 글에 여러 장 가능)
-- =============================================================

DROP TABLE IF EXISTS `board_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `board_image` (
  `IMAGE_NUM` int NOT NULL AUTO_INCREMENT,                        -- 이미지 번호
  `BOARD_NUM` int NOT NULL,                                       -- 어떤 게시글의 이미지인지
  `IMAGE_URL` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,   -- 이미지 주소 (Firebase Storage에 저장됨)
  PRIMARY KEY (`IMAGE_NUM`),
  KEY `BOARD_NUM` (`BOARD_NUM`),
  CONSTRAINT `board_image_ibfk_1` FOREIGN KEY (`BOARD_NUM`) REFERENCES `board` (`BOARD_NUM`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ board_image 데이터 (게시판에 올린 사진 4장이 있어!)

LOCK TABLES `board_image` WRITE;
/*!40000 ALTER TABLE `board_image` DISABLE KEYS */;
INSERT INTO `board_image` VALUES (3,15,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/board/1774364746799_174c.jpg'),(4,15,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/board/1774364749265_166a.png'),(5,18,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/board/1774365258362_152c.jpg'),(6,16,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/board/1774368448310_menu_kouign_amann.jpg');
/*!40000 ALTER TABLE `board_image` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 5] board_like - 게시판 좋아요 테이블
-- 누가 어떤 게시글을 좋아요 했는지 기록해!
-- 한 사람이 같은 글에 좋아요는 1번만 가능! (BOARD_NUM + USER_NUM 조합이 기본키)
-- =============================================================

DROP TABLE IF EXISTS `board_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `board_like` (
  `BOARD_NUM` int NOT NULL,                                       -- 좋아요 누른 게시글 번호
  `USER_NUM` int NOT NULL,                                        -- 좋아요 누른 사람 번호
  `CREATED_TIME` datetime DEFAULT CURRENT_TIMESTAMP,              -- 좋아요 누른 시간
  PRIMARY KEY (`BOARD_NUM`,`USER_NUM`),                           -- 복합 기본키: 게시글+사용자 조합이 고유해야 해!
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `board_like_ibfk_1` FOREIGN KEY (`BOARD_NUM`) REFERENCES `board` (`BOARD_NUM`),
  CONSTRAINT `board_like_ibfk_2` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ board_like 데이터 (지금은 좋아요 데이터가 없어!)

LOCK TABLES `board_like` WRITE;
/*!40000 ALTER TABLE `board_like` DISABLE KEYS */;
/*!40000 ALTER TABLE `board_like` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 6] course_comment - 코스 댓글 테이블
-- 빵지순례 코스에 달린 댓글을 저장해!
-- PARENT_NUM이 있으면 대댓글(답글)이야!
-- =============================================================

DROP TABLE IF EXISTS `course_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_comment` (
  `COMMENT_NUM` int NOT NULL AUTO_INCREMENT,                      -- 댓글 번호
  `COURSE_NUM` int NOT NULL,                                      -- 어떤 코스에 달린 댓글인지
  `USER_NUM` int NOT NULL,                                        -- 댓글 쓴 사람
  `PARENT_NUM` int DEFAULT NULL,                                  -- 부모 댓글 번호 (NULL이면 일반 댓글, 숫자면 대댓글!)
  `CONTENT` text COLLATE utf8mb4_general_ci NOT NULL,             -- 댓글 내용
  `CREATED_TIME` datetime DEFAULT CURRENT_TIMESTAMP,              -- 작성 시간
  PRIMARY KEY (`COMMENT_NUM`),
  KEY `COURSE_NUM` (`COURSE_NUM`),
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `course_comment_ibfk_1` FOREIGN KEY (`COURSE_NUM`) REFERENCES `courses` (`COURSE_NUM`) ON DELETE CASCADE,
  CONSTRAINT `course_comment_ibfk_2` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ course_comment 데이터 (지금은 코스 댓글이 없어!)

LOCK TABLES `course_comment` WRITE;
/*!40000 ALTER TABLE `course_comment` DISABLE KEYS */;
/*!40000 ALTER TABLE `course_comment` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 7] course_like - 코스 좋아요 테이블
-- 누가 어떤 코스를 좋아요 했는지 기록! (board_like랑 같은 구조)
-- =============================================================

DROP TABLE IF EXISTS `course_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_like` (
  `COURSE_NUM` int NOT NULL,                                      -- 좋아요 누른 코스 번호
  `USER_NUM` int NOT NULL,                                        -- 좋아요 누른 사람 번호
  `CREATED_TIME` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,    -- 좋아요 누른 시간
  PRIMARY KEY (`COURSE_NUM`,`USER_NUM`),                          -- 한 사람이 같은 코스에 좋아요는 1번만!
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `course_like_ibfk_1` FOREIGN KEY (`COURSE_NUM`) REFERENCES `courses` (`COURSE_NUM`) ON DELETE CASCADE,
  CONSTRAINT `course_like_ibfk_2` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ course_like 데이터 (코스 13번에 사용자 6번이 좋아요 1개!)

LOCK TABLES `course_like` WRITE;
/*!40000 ALTER TABLE `course_like` DISABLE KEYS */;
INSERT INTO `course_like` VALUES (13,6,'2026-03-24 16:34:11');
/*!40000 ALTER TABLE `course_like` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 8] course_place - 코스에 포함된 장소 테이블
-- 하나의 코스 안에 여러 빵집이 들어가잖아! 그 관계를 저장하는 테이블이야
-- 예: "마포 빵지순례" 코스 안에 → 프릳츠, 오월의 종, 리치몬드 과자점... 이렇게!
-- =============================================================

DROP TABLE IF EXISTS `course_place`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_place` (
  `PLACE_ORDER` int NOT NULL,                                     -- 코스에서 몇 번째 장소인지 (순서!)
  `COURSE_NUM` int NOT NULL,                                      -- 어떤 코스에 속하는지
  `PLACE_NUM` int NOT NULL,                                       -- 어떤 장소(빵집)인지
  `MEMO` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,    -- 이 장소에 대한 메모 (선택사항)
  `IS_THUMBNAIL` tinyint NOT NULL DEFAULT '0',                    -- 이 장소가 코스의 대표 이미지인지 (1이면 대표!)
  PRIMARY KEY (`COURSE_NUM`,`PLACE_NUM`),                         -- 같은 코스에 같은 장소는 1번만!
  KEY `PLACE_NUM` (`PLACE_NUM`),
  CONSTRAINT `course_place_ibfk_1` FOREIGN KEY (`COURSE_NUM`) REFERENCES `courses` (`COURSE_NUM`) ON DELETE CASCADE,
  CONSTRAINT `course_place_ibfk_2` FOREIGN KEY (`PLACE_NUM`) REFERENCES `places` (`PLACE_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ course_place 데이터 (각 코스에 어떤 빵집들이 몇 번째로 들어있는지!)

LOCK TABLES `course_place` WRITE;
/*!40000 ALTER TABLE `course_place` DISABLE KEYS */;
INSERT INTO `course_place` VALUES (1,4,170,NULL,1),(1,5,141,NULL,1),(1,6,199,NULL,1),(4,13,195,NULL,0),(3,13,196,NULL,0),(2,13,197,NULL,0),(1,13,198,NULL,1),(4,14,177,NULL,0),(3,14,180,NULL,0),(2,14,181,NULL,0),(1,14,193,NULL,1),(4,15,151,NULL,0),(3,15,154,NULL,0),(2,15,158,NULL,0),(1,15,164,NULL,1),(4,16,150,NULL,0),(3,16,152,NULL,0),(2,16,165,NULL,0),(1,16,202,NULL,1),(4,17,144,NULL,0),(3,17,197,NULL,0),(2,17,200,NULL,0),(1,17,201,NULL,1),(4,18,162,NULL,0),(3,18,175,NULL,0),(2,18,188,NULL,0),(1,18,189,NULL,1),(3,19,190,NULL,0),(2,19,195,NULL,0),(1,19,203,NULL,1),(4,19,204,NULL,0),(2,20,139,NULL,0),(3,20,149,NULL,0),(1,20,153,NULL,1),(3,21,144,NULL,0),(2,21,145,NULL,0),(1,21,168,NULL,1),(3,22,137,NULL,0),(2,22,198,NULL,0),(1,22,199,NULL,1);
/*!40000 ALTER TABLE `course_place` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 9] course_scrap - 코스 스크랩(북마크) 테이블
-- 마음에 드는 코스를 저장해두는 기능! (좋아요랑 비슷하지만 "저장" 개념)
-- =============================================================

DROP TABLE IF EXISTS `course_scrap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_scrap` (
  `COURSE_NUM` int NOT NULL,                                      -- 스크랩한 코스 번호
  `USER_NUM` int NOT NULL,                                        -- 스크랩한 사람 번호
  `CREATED_TIME` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,    -- 스크랩한 시간
  PRIMARY KEY (`COURSE_NUM`,`USER_NUM`),
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `course_scrap_ibfk_1` FOREIGN KEY (`COURSE_NUM`) REFERENCES `courses` (`COURSE_NUM`) ON DELETE CASCADE,
  CONSTRAINT `course_scrap_ibfk_2` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ course_scrap 데이터 (아직 스크랩한 사람이 없어!)

LOCK TABLES `course_scrap` WRITE;
/*!40000 ALTER TABLE `course_scrap` DISABLE KEYS */;
/*!40000 ALTER TABLE `course_scrap` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 10] courses - 코스 테이블 (메인! 빵지순례 코스!)
-- 사용자가 만든 빵집 코스를 저장하는 핵심 테이블이야
-- 예: "마포 빵지순례 코스", "연남동 디저트 투어" 등
-- =============================================================

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `COURSE_NUM` int NOT NULL AUTO_INCREMENT,                       -- 코스 번호 (자동 증가)
  `USER_NUM` int NOT NULL,                                        -- 코스를 만든 사람 번호
  `TITLE` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,       -- 코스 제목
  `SUBTITLE` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,    -- 코스 부제목 (짧은 설명)
  `CONTENT` text COLLATE utf8mb4_unicode_ci,                      -- 코스 상세 설명
  `CREATED_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,        -- 코스 만든 시간
  `COVER_IMAGE` text COLLATE utf8mb4_unicode_ci,                  -- 코스 커버 이미지 URL (여러 장이면 JSON 배열)
  PRIMARY KEY (`COURSE_NUM`),
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ courses 데이터 (빵지순례 코스 12개가 들어있어!)

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (4,2,'aaaaaaaa','ddddda','ddddda','2026-03-24 02:15:45','/uploads/course_1774318544064_728.png'),(5,2,'grgrggrg','grgrggrg',NULL,'2026-03-24 02:20:45','[\"/uploads/course_1774318822363_849.png\",\"/uploads/course_1774318826314_709.png\",\"/uploads/course_1774318829418_390.png\",\"/uploads/course_1774318832771_621.png\"]'),(6,2,'awdadwd','wdwadwad','wdwadwad','2026-03-24 02:59:53','[\"/uploads/course_1774321165266_795.png\",\"/uploads/course_1774321184708_262.png\",\"/uploads/course_1774321187489_583.png\"]'),(13,6,'마포 빵지순례 코스','마포구 베이커리 탐방','마포구에서 꼭 가봐야 할 빵집들을 모았습니다. 연남동부터 망원동까지 걸으며 다양한 빵을 맛보세요!','2026-03-24 13:51:34',NULL),(14,6,'연남동 디저트 투어','연남동 핫플 빵집 모음','연남동 골목골목 숨어있는 디저트 맛집들! 산책하면서 달달한 디저트를 즐겨보세요.','2026-03-24 13:51:34',NULL),(15,6,'강남 프리미엄 베이커리','강남구 고급 빵집 투어','강남에서 만나는 프리미엄 베이커리. 세련된 분위기와 고급 빵을 동시에 즐길 수 있어요.','2026-03-24 13:51:34',NULL),(16,6,'송파 빵 맛집 코스','송파구 빵집 탐방','송파구의 숨은 빵 맛집들을 소개합니다. 석촌호수 근처에서 빵지순례를 떠나보세요!','2026-03-24 13:51:34',NULL),(17,6,'서울 노포 빵집 투어','역사 깊은 빵집 순례','오랜 역사를 자랑하는 서울의 전통 빵집들입니다. 세월이 만든 깊은 맛을 경험해보세요.','2026-03-24 13:51:34',NULL),(18,6,'망원동 빵 산책','망원동 베이커리 산책로','망원동 골목을 걸으며 만나는 감성 빵집들. 한강공원 산책과 함께 즐기기 좋아요!','2026-03-24 13:51:34',NULL),(19,6,'크루아상 러버 코스','크루아상 맛집만 모았다','바삭한 크루아상을 좋아한다면 이 코스! 서울 최고의 크루아상 맛집들을 모았습니다.','2026-03-24 13:51:34',NULL),(20,6,'성수동 베이커리 탐방','성수동 빵집 코스','핫한 성수동에서 만나는 트렌디한 베이커리들. 카페거리와 함께 빵지순례를 즐겨보세요!','2026-03-24 13:51:34',NULL),(21,6,'종로 빵 여행','종로구 빵집 투어','고궁과 함께하는 종로 빵 여행. 한옥마을 근처 빵집들을 돌아보세요!','2026-03-24 13:51:34',NULL),(22,6,'이태원-용산 빵 코스','이태원 용산 베이커리','이국적인 이태원과 용산에서 만나는 특별한 빵집들. 다양한 나라의 빵을 한 코스에서 즐겨보세요!','2026-03-24 13:51:34',NULL);
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 11] draft_course - 임시저장 코스 테이블
-- 코스를 만들다가 중간에 저장한 거야! (아직 완성 안 된 코스)
-- json 타입: 여러 데이터를 한 칸에 넣을 수 있는 특별한 형식이야
-- =============================================================

DROP TABLE IF EXISTS `draft_course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `draft_course` (
  `DRAFT_NUM` int NOT NULL AUTO_INCREMENT,                        -- 임시저장 번호
  `USER_NUM` int NOT NULL,                                        -- 저장한 사람 번호
  `TITLE` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '',     -- 임시 제목 (비어있을 수 있어)
  `DESCRIPTION` text COLLATE utf8mb4_unicode_ci,                  -- 임시 설명
  `TAGS` json DEFAULT NULL,                                       -- 태그들 (JSON 형태: ["#서대문구", "#중구"] 이런 식)
  `PLACES` json DEFAULT NULL,                                     -- 장소 목록 (JSON 형태로 저장)
  `PLACE_COMMENTS` json DEFAULT NULL,                             -- 각 장소에 대한 메모 (JSON)
  `CREATED_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,        -- 처음 임시저장한 시간
  `UPDATED_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    -- 마지막으로 수정한 시간 (수정할 때마다 자동으로 바뀌어!)
  `COVER_IMAGES` text COLLATE utf8mb4_unicode_ci,                 -- 커버 이미지들
  PRIMARY KEY (`DRAFT_NUM`),
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `draft_course_ibfk_1` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ draft_course 데이터 (임시저장된 코스 1개가 있어!)

LOCK TABLES `draft_course` WRITE;
/*!40000 ALTER TABLE `draft_course` DISABLE KEYS */;
INSERT INTO `draft_course` VALUES (4,2,'awdadwd','wdwadwad','[]','[]','{}','2026-03-24 02:32:19','2026-03-24 02:59:30','[\"/uploads/course_1774321165266_795.png\"]');
/*!40000 ALTER TABLE `draft_course` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 12] event - 이벤트 테이블
-- 오븐로드에서 진행하는 이벤트 정보를 저장해!
-- 예: 빵지순례 스탬프 투어, 인증샷 콘테스트 등
-- =============================================================

DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event` (
  `EVENT_NUM` int NOT NULL AUTO_INCREMENT COMMENT '이벤트 번호',
  `USER_NUM` int NOT NULL COMMENT '작성자 번호',
  `TITLE` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '이벤트 제목',
  `DESCRIPTION` text COLLATE utf8mb4_unicode_ci COMMENT '이벤트 설명',
  `IMAGE` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '이벤트 이미지 URL',
  `START_DATE` date NOT NULL COMMENT '시작일',
  `END_DATE` date NOT NULL COMMENT '종료일',
  `REWARD` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '보상/혜택',
  `CREATED_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '등록일',
  PRIMARY KEY (`EVENT_NUM`),
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `event_ibfk_1` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ event 데이터 (이벤트 7개가 들어있어! 진행중/종료된 것 다 있어)

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES (1,6,'크리스마스 빵지순례 스탬프 투어','12월 한 달간 지정 빵집 5곳을 방문하고 스탬프를 모으면 특별 굿즈를 드려요! 빵 모양 키링, 에코백 등 한정판 굿즈를 놓치지 마세요.',NULL,'2026-03-01','2026-03-31','빵 모양 키링 + 에코백','2026-03-24 03:50:12'),(2,6,'나의 빵지순례 인증샷 콘테스트','빵지순례 코스를 돌며 찍은 인증샷을 올려주세요. 가장 맛있어 보이는 사진 TOP 10에게 빵집 상품권을 드립니다!',NULL,'2026-03-15','2026-04-15','빵집 상품권 5만원','2026-03-24 03:50:12'),(3,6,'이달의 베스트 코스 선정','매달 가장 인기 있는 코스를 선정하여 코스 제작자에게 특별 혜택을 드려요. 3월 베스트 코스에 도전해보세요!',NULL,'2026-03-01','2026-03-31','프리미엄 배지 + 빵집 상품권 3만원','2026-03-24 03:50:12'),(4,6,'신년 빵 복주머니 이벤트','2026년 새해를 맞아 앱 접속만 해도 랜덤 빵 쿠폰을 드려요! 매일 접속하면 더 큰 쿠폰이 나올 수도?!',NULL,'2026-04-01','2026-04-07','랜덤 빵 할인 쿠폰','2026-03-24 03:50:12'),(5,6,'빵지도 완성 프로젝트','아직 등록되지 않은 숨은 빵집을 제보해주세요. 제보 건수에 따라 빵 탐험가 뱃지를 드려요!',NULL,'2026-04-10','2026-05-31','빵 탐험가 뱃지 + 포인트','2026-03-24 03:50:12'),(6,6,'가을 빵 페스티벌 후기 이벤트','가을 빵 페스티벌에 참여하고 후기를 남겨주신 분들께 추첨을 통해 선물을 드렸어요. 당첨자 확인!',NULL,'2025-10-01','2025-10-31','빵집 이용권 세트','2026-03-24 03:50:12'),(7,6,'할로윈 빵 코스튬 이벤트','할로윈 테마 빵을 먹고 인증하면 할로윈 한정 뱃지를 드렸어요. 총 1,500명이 참여했습니다!',NULL,'2025-10-25','2025-11-03','할로윈 한정 뱃지','2026-03-24 03:50:12');
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 13] faq - 자주 묻는 질문 테이블
-- 관리자가 미리 만들어두는 Q&A! (사용자가 자주 물어보는 것들)
-- =============================================================

DROP TABLE IF EXISTS `faq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faq` (
  `FAQ_NUM` int NOT NULL AUTO_INCREMENT,                          -- FAQ 번호
  `USER_NUM` int NOT NULL,                                        -- 작성한 관리자 번호
  `FAQ_QUESTION` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL, -- 질문 내용
  `FAQ_ANSWER` text COLLATE utf8mb4_unicode_ci NOT NULL,          -- 답변 내용
  `DISPLAY_ORDER` int NOT NULL,                                   -- 보여주는 순서 (1이면 맨 위!)
  `CREATED_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,        -- 작성 시간
  PRIMARY KEY (`FAQ_NUM`),
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `faq_ibfk_1` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- ↓ faq 데이터 (아직 FAQ가 없어!)

LOCK TABLES `faq` WRITE;
/*!40000 ALTER TABLE `faq` DISABLE KEYS */;
/*!40000 ALTER TABLE `faq` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 14] notice - 공지사항 테이블
-- 관리자가 작성하는 공지사항을 저장해!
-- =============================================================

DROP TABLE IF EXISTS `notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notice` (
  `NOTICE_NUM` int NOT NULL AUTO_INCREMENT,                       -- 공지 번호
  `TITLE` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,       -- 공지 제목
  `CONTENT` text COLLATE utf8mb4_unicode_ci,                      -- 공지 내용
  `CREATED_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,        -- 작성 시간
  `USER_NUM` int NOT NULL,                                        -- 작성한 관리자 번호
  PRIMARY KEY (`NOTICE_NUM`),
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `notice_ibfk_1` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ notice 데이터 (공지사항 3개: 서비스 오픈, 커뮤니티 가이드, 3월 업데이트)

LOCK TABLES `notice` WRITE;
/*!40000 ALTER TABLE `notice` DISABLE KEYS */;
INSERT INTO `notice` VALUES (1,'오븐로드 서비스 오픈 안내','안녕하세요, 오븐로드 팀입니다.\n\n오븐로드 서비스가 정식 오픈되었습니다!\n\n빵집 코스를 만들고, 리뷰를 남기고, 다른 사용자들과 소통해보세요.\n\n감사합니다.','2026-03-24 03:21:25',6),(2,'커뮤니티 이용 가이드','안녕하세요, 오븐로드 팀입니다.\n\n커뮤니티를 이용하실 때 아래 사항을 지켜주세요.\n\n1. 타인을 존중해주세요\n2. 광고성 글은 삼가해주세요\n3. 빵과 관련된 유익한 정보를 공유해주세요\n\n즐거운 빵지순례 되세요!','2026-03-24 03:21:25',6),(3,'3월 업데이트 안내','안녕하세요, 오븐로드 팀입니다.\n\n3월 업데이트 내용을 안내드립니다.\n\n■ 주요 변경 사항\n1. 코스 댓글 기능 추가\n2. 장소 리뷰 기능 개선\n3. 임시저장 이미지 지원\n\n많은 이용 부탁드립니다!','2026-03-24 03:21:25',6);
/*!40000 ALTER TABLE `notice` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 15] place_category - 장소 카테고리 테이블
-- 각 빵집이 어떤 종류인지 분류해! (베이커리, 카페/디저트, 케이크전문, 샌드위치 등)
-- RIBBON_COUNT는 리본 수 (인기도 같은 거!)
-- =============================================================

DROP TABLE IF EXISTS `place_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `place_category` (
  `PLACE_CATEGORY_NUM` int NOT NULL AUTO_INCREMENT,               -- 카테고리 번호
  `PLACE_NUM` int NOT NULL,                                       -- 어떤 장소의 카테고리인지
  `CATEGORY_NAME` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL, -- 카테고리 이름 (베이커리, 카페/디저트 등)
  `RIBBON_COUNT` int DEFAULT '0',                                 -- 리본(추천) 수
  PRIMARY KEY (`PLACE_CATEGORY_NUM`),
  KEY `PLACE_NUM` (`PLACE_NUM`),
  CONSTRAINT `place_category_ibfk_1` FOREIGN KEY (`PLACE_NUM`) REFERENCES `places` (`PLACE_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ place_category 데이터 (68개 장소의 카테고리 정보!)

LOCK TABLES `place_category` WRITE;
/*!40000 ALTER TABLE `place_category` DISABLE KEYS */;
INSERT INTO `place_category` VALUES (137,137,'카페/디저트',1),(138,138,'케이크전문',0),(139,139,'카페/디저트',0),(140,140,'케이크전문',0),(141,141,'베이커리',0),(142,142,'베이커리',0),(143,143,'베이커리',0),(144,144,'베이커리',0),(145,145,'베이커리',0),(146,146,'베이커리',0),(147,147,'카페/디저트',0),(148,148,'카페/디저트',0),(149,149,'케이크전문',0),(150,150,'카페/디저트',0),(151,151,'베이커리',0),(152,152,'카페/디저트',0),(153,153,'베이커리',0),(154,154,'베이커리',2),(155,155,'베이커리',0),(156,156,'베이커리',0),(157,157,'베이커리',0),(158,158,'베이커리',0),(159,159,'베이커리',0),(160,160,'카페/디저트',0),(161,161,'베이커리',0),(162,162,'베이커리',0),(163,163,'카페/디저트',0),(164,164,'카페/디저트',0),(165,165,'카페/디저트',0),(166,166,'카페/디저트',0),(167,167,'베이커리',0),(168,168,'카페/디저트',0),(169,169,'카페/디저트',0),(170,170,'카페/디저트',0),(171,171,'카페/디저트',0),(172,172,'샌드위치',0),(173,173,'샌드위치',0),(174,174,'샌드위치',0),(175,175,'카페/디저트',0),(176,176,'카페/디저트',0),(177,177,'카페/디저트',0),(178,178,'카페/디저트',0),(179,179,'카페/디저트',0),(180,180,'카페/디저트',0),(181,181,'베이커리',0),(182,182,'베이커리',0),(183,183,'베이커리',0),(184,184,'베이커리',0),(185,185,'베이커리',0),(186,186,'카페/디저트',0),(187,187,'베이커리',0),(188,188,'베이커리',0),(189,189,'베이커리',0),(190,190,'베이커리',0),(191,191,'케이크전문',0),(192,192,'카페/디저트',0),(193,193,'카페/디저트',0),(194,194,'베이커리',0),(195,195,'베이커리',0),(196,196,'카페/디저트',1),(197,197,'베이커리',2),(198,198,'베이커리',2),(199,199,'베이커리',2),(200,200,'베이커리',2),(201,201,'베이커리',2),(202,202,'베이커리',2),(203,203,'베이커리',2),(204,204,'베이커리',2);
/*!40000 ALTER TABLE `place_category` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 16] place_image - 장소(빵집) 사진 테이블
-- 각 빵집의 사진을 저장해! (한 빵집에 여러 장 가능)
-- Firebase Storage에 올린 이미지 URL을 저장하는 거야
-- =============================================================

DROP TABLE IF EXISTS `place_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `place_image` (
  `PLACE_IMAGE_NUM` int NOT NULL AUTO_INCREMENT,                  -- 이미지 번호
  `PLACE_NUM` int NOT NULL,                                       -- 어떤 빵집의 사진인지
  `IMAGE_URL` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,   -- 사진 URL (Firebase에 저장됨)
  PRIMARY KEY (`PLACE_IMAGE_NUM`),
  KEY `PLACE_NUM` (`PLACE_NUM`),
  CONSTRAINT `place_image_ibfk_1` FOREIGN KEY (`PLACE_NUM`) REFERENCES `places` (`PLACE_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ place_image 데이터 (빵집 사진 202장! 각 빵집당 약 3장씩)

LOCK TABLES `place_image` WRITE;
/*!40000 ALTER TABLE `place_image` DISABLE KEYS */;
INSERT INTO `place_image` VALUES (1,137,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/137/다운로드.jpg'),(2,137,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/137/%EB%8B%A4%EC%9A%B4%EB%A1%9C%EB%93%9C%20(1).jpg'),(3,137,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/137/%EB%8B%A4%EC%9A%B4%EB%A1%9C%EB%93%9C%20(2).jpg'),(4,138,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/138/138a.jpg'),(5,138,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/138/138b.jpg'),(6,138,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/138/138c.jpg'),(7,139,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/139/139a.jpg'),(8,139,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/139/139b.jpg'),(9,139,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/139/139c.jpg'),(10,140,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/140/140a.jpg'),(11,140,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/140/140b.png'),(12,140,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/140/140c.jpg'),(13,141,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/141/141a.jpg'),(14,141,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/141/141b.jpg'),(15,141,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/141/141c.jpg'),(16,142,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/142/142a.jpg'),(17,142,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/142/142b.jpg'),(18,142,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/142/142c.jpg'),(19,143,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/143/143a.jpg'),(20,143,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/143/143b.jpg'),(21,143,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/143/143c.jpg'),(22,144,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/144/144a.jpg'),(23,144,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/144/144b.jpg'),(24,144,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/144/144c.jpg'),(25,145,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/145/145a.jpg'),(26,145,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/145/145b.jpg'),(27,145,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/145/145c.jpg'),(28,146,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/146/146a.jpg'),(29,146,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/146/146b.jpg'),(30,146,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/146/146c.jpg'),(31,147,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/147/147a.jpg'),(32,147,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/147/147b.jpg'),(33,147,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/147/147c.jpg'),(34,148,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/148/148a.jpg'),(35,148,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/148/148b.jpg'),(36,148,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/148/148c.jpg'),(37,149,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/149/149a.jpg'),(38,149,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/149/149b.jpg'),(39,149,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/149/149c.jpg'),(40,150,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/150/150a.jpg'),(41,150,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/150/150b.jpg'),(42,150,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/150/150c.jpg'),(43,151,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/151/151a.jpg'),(44,151,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/151/151b.jpg'),(45,151,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/151/151c.jpg'),(46,152,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/152/152a.jpg'),(47,152,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/152/152b.jpg'),(48,152,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/152/152c.jpg'),(49,153,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/153/153a.jpg'),(50,153,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/153/153b.jpg'),(51,153,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/153/153c.jpg'),(52,154,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/154/154a.jpg'),(53,154,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/154/154b.jpg'),(54,154,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/154/154c.jpg'),(55,155,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/155/155a.jpg'),(56,155,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/155/155b.jpg'),(57,155,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/155/155c.jpg'),(58,156,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/156/156a.jpg'),(59,156,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/156/156b.jpg'),(60,156,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/156/156c.jpg'),(61,157,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/157/157a.jpg'),(62,157,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/157/157b.jpg'),(63,157,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/157/157c.jpg'),(64,158,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/158/158a.jpg'),(65,158,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/158/158b.jpg'),(66,158,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/158/158c.jpg'),(67,159,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/159/159a.jpg'),(68,159,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/159/159b.jpg'),(69,159,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/159/159c.jpg'),(70,160,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/160/160a.jpg'),(71,160,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/160/160b.jpg'),(72,160,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/160/160c.jpg'),(73,161,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/161/161a.jpg'),(74,161,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/161/161b.jpg'),(75,161,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/161/161c.jpg'),(76,162,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/162/162a.jpg'),(77,162,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/162/162b.jpg'),(78,162,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/162/162c.jpg'),(79,163,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/163/163a.jpg'),(80,163,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/163/163b.jpg'),(81,163,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/163/163c.jpg'),(82,164,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/164/164a.jpg'),(83,164,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/164/164b.jpg'),(84,164,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/164/164c.jpg'),(85,165,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/165/165a.jpg'),(86,165,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/165/165b.jpg'),(87,165,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/165/165c.jpg'),(88,166,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/166/166a.png'),(89,166,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/166/166b.jpg'),(90,166,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/166/166c.jpg'),(91,167,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/167/167a.jpg'),(92,167,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/167/167b.jpg'),(93,167,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/167/167c.jpg'),(94,168,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/168/168a.jpg'),(95,168,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/168/168b.jpg'),(96,168,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/168/168c.jpg'),(97,169,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/169/169a.jpg'),(98,169,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/169/169b.jpg'),(99,169,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/169/169c.jpg'),(100,170,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/170/170a.jpg'),(101,170,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/170/170b.jpg'),(102,170,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/170/170c.jpg'),(103,171,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/171/171a.png'),(104,172,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/172/172a.jpg'),(105,172,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/172/172b.jpg'),(106,172,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/172/172c.jpg'),(107,173,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/173/173a.jpg'),(108,173,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/173/173b.jpg'),(109,173,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/173/173c.jpg'),(110,174,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/174/174a.jpg'),(111,174,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/174/174b.jpg'),(112,174,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/174/174c.jpg'),(113,175,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/175/175a.jpg'),(114,175,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/175/175b.jpg'),(115,175,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/175/175c.jpg'),(116,176,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/176/176a.jpg'),(117,176,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/176/176b.jpg'),(118,176,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/176/176c.jpg'),(119,177,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/177/177a.jpg'),(120,177,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/177/177b.jpg'),(121,177,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/177/177c.jpg'),(122,178,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/178/178a.jpg'),(123,178,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/178/178b.jpg'),(124,178,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/178/178c.jpg'),(125,179,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/179/179a.jpg'),(126,179,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/179/179b.jpg'),(127,179,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/179/179c.jpg'),(128,180,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/180/180a.jpg'),(129,180,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/180/180b.jpg'),(130,180,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/180/180c.jpg'),(131,181,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/181/181a.jpg'),(132,181,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/181/181b.jpg'),(133,181,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/181/181c.jpg'),(134,182,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/182/182a.jpg'),(135,182,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/182/182b.jpg'),(136,182,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/182/182c.png'),(137,183,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/183/183a.jpg'),(138,183,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/183/183b.jpg'),(139,183,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/183/183c.jpg'),(140,184,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/184/184a.jpg'),(141,184,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/184/184b.jpg'),(142,184,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/184/184c.jpg'),(143,185,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/185/185a.jpg'),(144,185,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/185/185b.jpg'),(145,185,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/185/185c.jpg'),(146,186,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/186/186a.jpg'),(147,186,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/186/186b.jpg'),(148,186,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/186/186c.jpg'),(149,187,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/187/187a.jpg'),(150,187,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/187/187b.jpg'),(151,187,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/187/187c.jpg'),(152,188,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/188/188a.jpg'),(153,188,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/188/188b.jpg'),(154,188,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/188/188c.jpg'),(155,189,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/189/189a.jpg'),(156,189,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/189/189b.png'),(157,189,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/189/189c.jpg'),(158,190,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/190/190a.jpg'),(159,190,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/190/190b.jpg'),(160,190,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/190/190c.jpg'),(161,191,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/191/191a.jpg'),(162,191,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/191/191b.jpg'),(163,191,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/191/191c.jpg'),(164,192,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/192/192a.jpg'),(165,192,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/192/192b.jpg'),(166,192,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/192/192c.jpg'),(167,193,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/193/193a.jpg'),(168,193,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/193/193b.jpg'),(169,193,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/193/193c.jpg'),(170,194,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/194/194a.jpg'),(171,194,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/194/194b.jpg'),(172,194,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/194/194c.jpg'),(173,195,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/195/195a.jpg'),(174,195,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/195/195b.jpg'),(175,195,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/195/195c.jpg'),(176,196,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/196/196a.jpg'),(177,196,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/196/196b.jpg'),(178,196,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/196/196c.jpg'),(179,197,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/197/197a.jpg'),(180,197,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/197/197b.jpg'),(181,197,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/197/197c.jpg'),(182,198,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/198/198a.jpg'),(183,198,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/198/198b.jpg'),(184,198,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/198/198c.jpg'),(185,199,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/199/199a.jpg'),(186,199,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/199/199b.jpg'),(187,199,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/199/199c.jpg'),(188,200,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/200/200a.jpg'),(189,200,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/200/200b.jpg'),(190,200,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/200/200c.jpg'),(191,201,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/201/201a.jpg'),(192,201,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/201/201b.jpg'),(193,201,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/201/201c.jpg'),(194,202,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/202/202a.jpg'),(195,202,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/202/202b.jpg'),(196,202,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/202/202c.jpg'),(197,203,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/203/203a.jpg'),(198,203,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/203/203b.jpg'),(199,203,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/203/203c.jpg'),(200,204,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/204/204a.jpg'),(201,204,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/204/204b.jpg'),(202,204,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/204/204c.jpg');
/*!40000 ALTER TABLE `place_image` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 17] place_menu - 빵집 메뉴 테이블
-- 각 빵집에서 파는 빵/메뉴 이름과 가격을 저장해!
-- =============================================================

DROP TABLE IF EXISTS `place_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `place_menu` (
  `MENU_NUM` int NOT NULL AUTO_INCREMENT,                         -- 메뉴 번호
  `PLACE_NUM` int NOT NULL,                                       -- 어떤 빵집의 메뉴인지
  `MENU_NAME` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,   -- 메뉴 이름 (크루아상, 소금빵 등)
  `PRICE` int DEFAULT '0',                                        -- 가격 (원 단위)
  `IMAGE_URL` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL, -- 메뉴 사진 URL (없을 수도 있어)
  PRIMARY KEY (`MENU_NUM`),
  KEY `PLACE_NUM` (`PLACE_NUM`),
  CONSTRAINT `place_menu_ibfk_1` FOREIGN KEY (`PLACE_NUM`) REFERENCES `places` (`PLACE_NUM`)
) ENGINE=InnoDB AUTO_INCREMENT=541 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ place_menu 데이터 (빵집 메뉴 540개! 각 빵집의 메뉴와 가격이 있어)

LOCK TABLES `place_menu` WRITE;
/*!40000 ALTER TABLE `place_menu` DISABLE KEYS */;
INSERT INTO `place_menu` VALUES (1,137,'Quark Mini',6000,NULL),(2,137,'Set menu',11000,NULL),(3,137,'Signature-A',11000,NULL),(4,137,'Brotzeit A',5500,NULL),(5,137,'Ethiopia',5000,NULL),(6,137,'Linen & Beige',5000,NULL),(7,137,'Decaffeinated',5000,NULL),(8,137,'Signature-B',11000,NULL),(9,137,'BASIC(only preorder)',12000,NULL),(10,138,'밀푀유',11000,NULL),(11,138,'레몬타르트',9500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_lemon_tart.jpg'),(12,138,'오페라',10000,NULL),(13,139,'시그니처 누아',13000,NULL),(14,139,'시그니처 블랑',13000,NULL),(15,139,'바닐라 카라멜 밀푀유',12500,NULL),(16,139,'피스타치오 페스티벌',12500,NULL),(17,139,'이스파한 (시즌메뉴)',12500,NULL),(18,139,'포레 누아',12000,NULL),(19,139,'스트로베리 밤 (시즌메뉴)',11000,NULL),(20,140,'주문제작 케익/화과자',0,NULL),(21,141,'꿀고르곤바게트',6300,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(22,141,'흑임자앙버터',6300,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_black_sesame_angbutter.jpg'),(23,141,'바게트',4300,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(24,141,'바삭한무화과빵',6300,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_fig_bread.jpg'),(25,141,'파파바게트',6000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(26,141,'바게트샌드위치',6000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(27,141,'크루아상',4500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_croissant.jpg'),(28,141,'버터소금빵',3900,NULL),(29,141,'크라상 샌드위치',8000,NULL),(30,141,'얼그레이파이',4600,NULL),(31,142,'흑임자앙버터',6300,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_black_sesame_angbutter.jpg'),(32,142,'꿀고르곤바게트',6300,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(33,142,'레몬딜잠봉뵈르',7800,NULL),(34,142,'바삭한무화과빵',6300,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_fig_bread.jpg'),(35,142,'크루아상',4500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_croissant.jpg'),(36,142,'소금빵',3900,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_saltbread.jpg'),(37,142,'바게트',4300,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(38,142,'파파바게트',6000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(39,142,'바게트샌드위치',6000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(40,143,'우유크림빵',3300,NULL),(41,143,'아메리카노',3800,NULL),(42,143,'호밀빵',5800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_rye_bread.jpg'),(43,143,'갓볶은원두',19000,NULL),(44,144,'Garlic Bread',3900,NULL),(45,144,'Garlic Crumble',4500,NULL),(46,144,'Soft Cream G/B',5100,NULL),(47,144,'Truffle Cream G/B',5300,NULL),(48,144,'Cheese Garlic Bread',6200,NULL),(49,144,'Spicy Ham & Cheese',6800,NULL),(50,145,'겨울한정 생크림딸기',6200,NULL),(51,145,'바스크 치즈 타르트',5500,NULL),(52,145,'뉴욕롤 5종',5000,NULL),(53,145,'당근라페 샌드위치',7900,NULL),(54,145,'바질 샌드위치',7900,NULL),(55,145,'에그베이컨 샌드위치',7500,NULL),(56,145,'솔트',4800,NULL),(57,145,'플레인',4800,NULL),(58,145,'소금빵',3800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_saltbread.jpg'),(59,145,'카야잼',5500,NULL),(60,146,'홍국슈크림빵',5900,NULL),(61,146,'북한산솔방울빵',5900,NULL),(62,146,'아메리카노/디카페인',6500,NULL),(63,146,'카페모카',7500,NULL),(64,146,'수제캐러멜마끼아또',7500,NULL),(65,147,'오리지널 티라미수',26000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_original_tiramisu.jpg'),(66,147,'솔티카라멜 티라미수',27000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_original_tiramisu.jpg'),(67,147,'딸기우유 티라미수',29000,NULL),(68,147,'쿠키앤밀크 티라미수',27000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_original_tiramisu.jpg'),(69,147,'오리지널 티라미수(레스스윗)',27000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_original_tiramisu.jpg'),(70,147,'카페라떼(S)',4900,NULL),(71,147,'빅 아메리카노',4900,NULL),(72,148,'딸기우유티라미수',29000,NULL),(73,148,'오리지널 티라미수',26000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_original_tiramisu.jpg'),(74,148,'솔티카라멜 티라미수',27000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_original_tiramisu.jpg'),(75,148,'오리지널 티라미수 (레스스윗)',27000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_original_tiramisu.jpg'),(76,148,'쿠키앤밀크 티라미수',27000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_original_tiramisu.jpg'),(77,148,'빅카페라떼',6900,NULL),(78,148,'빅아메리카노',4900,NULL),(79,150,'레브두 만겹크로와상',5800,NULL),(80,150,'시즌 멜바',0,NULL),(81,150,'쁘띠가또',0,NULL),(82,150,'복숭아 플레이트',22000,NULL),(83,150,'바닐라타르트',9500,NULL),(84,151,'빵오르방',6800,NULL),(85,151,'무화과깜빠뉴',6300,NULL),(86,151,'고구마브리오슈',6200,NULL),(87,151,'바게트',4000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(88,151,'베이글',3500,NULL),(89,151,'명란바게트',5200,NULL),(90,151,'치즈 치아바타',4500,NULL),(91,151,'올리브 치아바타',4500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_olive_ciabatta.jpg'),(92,151,'크렌베리크림치즈깜빠뉴',6300,NULL),(93,152,'스폴리아텔레(바닐라,쇼콜라)',9000,NULL),(94,152,'카놀리',6000,NULL),(95,152,'샤를로트',10900,NULL),(96,152,'피스타치오크림라떼(시그니처)',7500,NULL),(97,152,'파마산치즈 바스크',7300,NULL),(98,152,'한라봉 부케',9800,NULL),(99,152,'밤말차라떼',6500,NULL),(100,152,'딸기 티라미수(시즌 한정)',10500,NULL),(101,152,'루즈 에 누와르',9800,NULL),(102,153,'NEW 상하이 버터떡(NO밀가루)',0,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_butterttok.jpg'),(103,153,'NEW 두바이쫀득쿠키',7500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_cookie.jpg'),(104,153,'BEST. 고짠 고짠 소금빵',3800,NULL),(105,153,'BEST. 갈바 속촉 앙버터',5500,NULL),(106,153,'3월 한정메뉴 프리미엄 생딸기케이크',38000,NULL),(107,153,'BEST. 고메버터 프레첼',5500,NULL),(108,153,'밤식빵',6500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_chestnut_bread.jpg'),(109,153,'3월 한정메뉴 보틀 생딸기 케이크',6000,NULL),(110,153,'바스크 치즈 케이크',7000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_basque_cheesecake.jpg'),(111,154,'이탈리안 샌드위치',15900,NULL),(112,154,'페펠로 올리브 푸가스',7500,NULL),(113,154,'제철과일 샌드',7500,NULL),(114,154,'인얼스 로스터리 아메리카노(ICE)',5000,NULL),(115,154,'인얼스 로스터리 아메리카노(HOT)',5000,NULL),(116,154,'티라미수',7000,NULL),(117,154,'샌드위치 세트(10:30 am~)',0,NULL),(118,154,'잠봉 뵈르 세트(AM10:30~)',23900,NULL),(119,154,'프리미엄 샌드위치(10:30 am~)',0,NULL),(120,154,'잠봉 뵈르 샌드위치(AM10:30~)',14200,NULL),(121,155,'NEW 상하이 버터떡(NO밀가루)',0,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_butterttok.jpg'),(122,155,'두바이 쫀득쿠키',7500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_cookie.jpg'),(123,155,'고짠고짠 소금빵',3800,NULL),(124,155,'갈바속촉 앙버터',5000,NULL),(125,155,'버터프레첼',5000,NULL),(126,155,'밤식빵',6500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_chestnut_bread.jpg'),(127,155,'천연발효종 무화과깜빠뉴',6500,NULL),(128,155,'초코바게트',5000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(129,155,'쌀 엔젤쉬폰',8000,NULL),(130,156,'NEW 상하이 버터떡(NO밀가루)',0,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_butterttok.jpg'),(131,156,'소금빵',3500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_saltbread.jpg'),(132,157,'NEW 상하이 버터떡',0,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_butterttok.jpg'),(133,157,'NEW 두바이쫀득쿠키',7500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_cookie.jpg'),(134,157,'25만개 판매돌파 고짠고짠 소금빵',3500,NULL),(135,157,'40만개 판매돌파 갈바속촉 앙버터',5000,NULL),(136,157,'프리미엄 생딸기케이크',38000,NULL),(137,157,'앙버터',5500,NULL),(138,157,'쫀득쿠키 3종',3500,NULL),(139,157,'고단백 우유식빵',5500,NULL),(140,158,'쌀',5000,NULL),(141,158,'에브리띵',4500,NULL),(142,158,'스캘리언',4200,NULL),(143,158,'쑥',5500,NULL),(144,158,'플레인',4200,NULL),(145,158,'통밀',4500,NULL),(146,158,'통밀에브리띵',4500,NULL),(147,158,'갈릭',4500,NULL),(148,158,'어니언',4500,NULL),(149,159,'그린 치아바타',6000,NULL),(150,159,'소금 치아바타',4800,NULL),(151,159,'치아바타 샌드위치',16400,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_olive_ciabatta.jpg'),(152,159,'깜파뉴 [비건]',6200,NULL),(153,159,'무화과 깜파뉴 [비건]',5400,NULL),(154,159,'100%호밀 깜파뉴 [비건]',6500,NULL),(155,159,'수제 명란 바게트',6500,NULL),(156,159,'100% 유기농 통밀 식빵[비건]',7500,NULL),(157,159,'치아바타 [비건]',4200,NULL),(158,160,'산타',11000,NULL),(159,160,'트리',11000,NULL),(160,160,'루돌프',11000,NULL),(161,160,'눈사람',11000,NULL),(162,160,'벡조',9800,NULL),(163,160,'발렌타인',9800,NULL),(164,160,'에끌레어 딸기',8500,NULL),(165,160,'홍시',9800,NULL),(166,160,'사과 무스',9800,NULL),(167,161,'소금크림빵',3500,NULL),(168,161,'제주말차크림빵',3500,NULL),(169,161,'리얼딸기크림빵',3500,NULL),(170,161,'덜단팥크림빵',3700,NULL),(171,161,'그릭요거트크림빵',3500,NULL),(172,161,'말차단팥크림빵',3800,NULL),(173,162,'감동의 대파빵',7200,NULL),(174,162,'말차 맘모스',7200,NULL),(175,162,'얼그레이 크림빵',4000,NULL),(176,163,'크림도넛',4000,NULL),(177,163,'푸딩 (바닐라, 말차, 초코)',5800,NULL),(178,163,'글레이즈 도넛',2500,NULL),(179,163,'순우유도넛',4000,NULL),(180,163,'딸기순우유도넛 (12월~5월)',4700,NULL),(181,163,'로쉐도넛',4500,NULL),(182,163,'바닐라도넛',4000,NULL),(183,163,'초콜릿도넛',4000,NULL),(184,163,'딸기도넛 (6월~11월)',4000,NULL),(185,164,'아떼 압생트',18000,NULL),(186,164,'시가 초콜릿 박스',44000,NULL),(187,164,'딸기 홀케이크',58000,NULL),(188,164,'왕딸기 타르트 홀케이크',54000,NULL),(189,164,'딸기 몬테네그로',19000,NULL),(190,164,'애플타탄 시가',18000,NULL),(191,164,'파운드 케이크',36000,NULL),(192,164,'에멘탈 바스크 치즈케이크',35000,NULL),(193,164,'ADDE 초코쿠키 선물세트',27600,NULL),(194,165,'(넷플릭스 천하제빵)칠리옥수수빵',7000,NULL),(195,165,'(액설런트)맨들러크림라떼',7000,NULL),(196,165,'허니브레드(베이크드)',9000,NULL),(197,165,'애플크로와상샌드위치',9500,NULL),(198,165,'트러플 햄치즈 샌드위치',9500,NULL),(199,165,'허니 당근라페 샌드위치',9500,NULL),(200,165,'더블버터소금빵',3500,NULL),(201,165,'곰돌이 식빵',5500,NULL),(202,165,'토마토수프 + 마늘바게트3pc',8900,NULL),(203,166,'쌀베이글_허니버터',0,NULL),(204,166,'쌀베이글_버터솔트',0,NULL),(205,166,'쌀베이글_현미쌀',0,NULL),(206,167,'아키소바빵',4000,NULL),(207,167,'초코라떼',4500,NULL),(208,167,'아이스티',3500,NULL),(209,167,'유자차',3000,NULL),(210,167,'얼그레이',3000,NULL),(211,167,'자몽차',3000,NULL),(212,167,'말차멜론빵',3400,NULL),(213,167,'앙꼬버터',3300,NULL),(214,167,'명란 바게트',3200,NULL),(215,167,'새우카츠버거',5000,NULL),(216,167,'아메리카노',3500,NULL),(217,167,'카페라떼',4000,NULL),(218,167,'카페모카',4500,NULL),(219,167,'바닐라라떼',4500,NULL),(220,167,'우유',3000,NULL),(221,168,'핑크빛 정원',8500,NULL),(222,168,'오렌지꽃&딸기 에끌레어',8600,NULL),(223,168,'붉은과일치즈케이크',9200,NULL),(224,168,'바이올렛',8500,NULL),(225,168,'카라이브',9300,NULL),(226,168,'레몬타르트',8800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_lemon_tart.jpg'),(227,168,'프랄리네 밀페유',8900,NULL),(228,168,'이베리스',8600,NULL),(229,168,'생토노레',8700,NULL),(230,169,'버터떡',8000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_butterttok.jpg'),(231,169,'두바이 쫀득쿠키',6500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_cookie.jpg'),(232,169,'말차티라미수',14000,NULL),(233,169,'하트팬케이크',13000,NULL),(234,169,'토끼산도',12000,NULL),(235,169,'말차 딸기 라떼',8000,NULL),(236,169,'말차라떼',7000,NULL),(237,169,'말차 오트 라떼',7500,NULL),(238,169,'딸기크로플',15000,NULL),(239,170,'쭈롱키',0,NULL),(240,170,'라이트쭈키',0,NULL),(241,170,'쭈크박스',0,NULL),(242,170,'아메리카노',5000,NULL),(243,170,'카페라떼',5500,NULL),(244,170,'바닐라라떼',6000,NULL),(245,170,'말차라떼',6000,NULL),(246,170,'현미라떼',6000,NULL),(247,170,'레몬민트에이드',6000,NULL),(248,170,'청귤에이드',6000,NULL),(249,170,'루이보스',5000,NULL),(250,172,'크리미 에그번',9000,NULL),(251,172,'메쉬드 포테이토',9500,NULL),(252,172,'그릴드 페스토',11000,NULL),(253,172,'토마토 칠리 치킨',12000,NULL),(254,172,'할라피뇨 크리미 머쉬룸',12800,NULL),(255,172,'살라미 코토 포카치아',13500,NULL),(256,173,'금귤 올리브 샐러드',12000,NULL),(257,173,'딸기 크루아상',7500,NULL),(258,173,'피스타치오 초콜릿 크루아상',7000,NULL),(259,173,'크루아상 샌드위치',11000,NULL),(260,173,'사워도우 샌드위치',13000,NULL),(261,173,'치아바타 샌드위치',14000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_olive_ciabatta.jpg'),(262,173,'빵과 버터',7000,NULL),(263,173,'채소피클',3000,NULL),(264,174,'그릴드치즈 토스트',13000,NULL),(265,174,'쉬림프 번',11000,NULL),(266,174,'나나이모',6000,NULL),(267,174,'시모어 크림커피',6500,NULL),(268,174,'체스트넛 잼 토스트',8500,NULL),(269,174,'컨츄리 스틱',6000,NULL),(270,174,'햄 앤 치즈 샌드위치',13000,NULL),(271,174,'클럽 샌드위치',12000,NULL),(272,174,'깜빠뉴 플레이트',9000,NULL),(273,175,'글루텐프리 구움과자 BOX',3900,NULL),(274,175,'시즌 케이크',0,NULL),(275,175,'고드니비앙꼬',6900,NULL),(276,175,'시즌 메뉴',0,NULL),(277,175,'필터커피',0,NULL),(278,175,'아메리카노',5000,NULL),(279,175,'라떼',5900,NULL),(280,175,'바닐라빈 라떼',6300,NULL),(281,175,'클래식 비엔나',6600,NULL),(282,176,'소금 버터떡(3ea)',7800,NULL),(283,176,'시즌메뉴',0,NULL),(284,176,'두바이 휘낭시에',5800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_financier.jpg'),(285,176,'필터커피',0,NULL),(286,176,'글루텐프리 구움과자 BOX',0,NULL),(287,176,'godny bianco',6900,NULL),(288,176,'시즌 케이크',0,NULL),(289,176,'Classic Vienna',6600,NULL),(290,176,'vanila latte',6300,NULL),(291,177,'버터떡 4P',8300,NULL),(292,177,'두바이 쫀득쿠키',5800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_cookie.jpg'),(293,177,'하트 초콜렛 1P',9500,NULL),(294,177,'[시즌한정] 크림볼 딸기 푸딩',7800,NULL),(295,177,'[겨울한정] 크림볼 밤 티라미슈 푸딩',7800,NULL),(296,177,'두바이 초코 크림볼 푸딩',15800,NULL),(297,177,'우유 생딸기 케이크_미니 사이즈',33000,NULL),(298,177,'우유 생딸기 케이크_1호사이즈',43000,NULL),(299,177,'두바이 쫀득쿠키SET',37000,NULL),(300,178,'버터떡(3ea)',5500,NULL),(301,178,'바스크치즈케이크',7900,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_basque_cheesecake.jpg'),(302,178,'크림브륄레바스크치즈케이크',8500,NULL),(303,178,'초코크림볼바치게',8700,NULL),(304,178,'(Half)머쉬룸 치즈 샌드위치',6000,NULL),(305,178,'무화과 크림치즈 바게트',6800,NULL),(306,178,'앙버터 초코 바게트',6800,NULL),(307,178,'에치콘 크루아상',5100,NULL),(308,178,'햄 올리브 포카치아',5300,NULL),(309,179,'오렌지멍 케이크',11000,NULL),(310,179,'베리멍 케이크',11000,NULL),(311,179,'오순도순 쿠키 3pcs set',10000,NULL),(312,179,'말차딸기라떼',6900,NULL),(313,179,'시나몬라떼',7000,NULL),(314,179,'클래식 티라미수',9000,NULL),(315,179,'오순도순행케+오순도순쿠키1pcs',15000,NULL),(316,179,'오순도순행케',11500,NULL),(317,179,'Osds 커피젤리',6500,NULL),(318,180,'두바이 떠먹게',15900,NULL),(319,180,'두바이 피스타치오 에그타르트',11000,NULL),(320,180,'두바이 브라우니 에그타르트',10000,NULL),(321,180,'피스타치오 에그타르트',6000,NULL),(322,180,'딸기쇼트',8000,NULL),(323,180,'에그타르트',4000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_eggtart.jpg'),(324,180,'디얼스라떼',7000,NULL),(325,180,'스콘',3800,NULL),(326,180,'솔티 휘낭시에',2300,NULL),(327,181,'고구마브릴레',5700,NULL),(328,181,'버터떡(4개입+연유소스)',6500,NULL),(329,181,'황치즈퐁당',7500,NULL),(330,181,'옥수수부들이',6300,NULL),(331,181,'고구마부들이',6300,NULL),(332,181,'목포에서왔새우',6900,NULL),(333,181,'고구마는사랑해',7300,NULL),(334,181,'명란랜치소금빵',4500,NULL),(335,181,'인간사료 러스크(콘소메/마늘)',6200,NULL),(336,182,'기본 사워도우',8000,NULL),(337,182,'호밀100% 사워도우',10500,NULL),(338,182,'드라이토마토&케이퍼&페타치즈 사워도우',13500,NULL),(339,182,'그린&블랙 올리브 사워도우',10500,NULL),(340,182,'선드라이 토마토 치아바타',5000,NULL),(341,182,'올리브&치즈 치아바타',4200,NULL),(342,182,'기본 치아바타',3500,NULL),(343,182,'통밀50%병아리콩&율무&수수 사워도우',9800,NULL),(344,182,'호밀50% 건자두&해바라기씨 사워도우',9800,NULL),(345,182,'통밀100% 사워도우',9800,NULL),(346,182,'그린올리브 사워도우',9800,NULL),(347,182,'치즈&할라피뇨 사워도우',10500,NULL),(348,182,'제주 밤호박&크림치즈 사워도우',5800,NULL),(349,182,'씨드 사워도우',9000,NULL),(350,183,'빵 아 라 샤테뉴',16000,NULL),(351,183,'빵 오 마이스',14000,NULL),(352,183,'빵 아 라부완',14000,NULL),(353,183,'통밀빵',12000,NULL),(354,183,'메밀빵',17000,NULL),(355,183,'호밀빵',11000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_rye_bread.jpg'),(356,183,'포카치아 샌드위치',10700,NULL),(357,183,'잠봉 뵈르',10400,NULL),(358,183,'빵 오 르방(플레인 사워도우)',6700,NULL),(359,184,'버터떡',5500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_butterttok.jpg'),(360,184,'두바이쫀득쿠키',5500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_cookie.jpg'),(361,184,'로투스 카다이프 쿠키',4800,NULL),(362,184,'피스타치오 페이스트 쿠키',5200,NULL),(363,184,'보닛밤양꿈',4500,NULL),(364,184,'딕만스쿠키',4000,NULL),(365,184,'초코나무 녹차슈',4000,NULL),(366,184,'말차 가나슈쿠키',3900,NULL),(367,184,'피스타치오 가나슈 쿠키',4800,NULL),(368,185,'초코바게트',3800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(369,185,'탕종소금빵',3800,NULL),(370,185,'트리플치즈치아바타',4000,NULL),(371,185,'페페로니포카치아',5500,NULL),(372,185,'블루베리 크림치즈 식빵',4000,NULL),(373,185,'포테이토베이컨포카치아',6000,NULL),(374,185,'토마토바질포카치아',5500,NULL),(375,185,'올리브가득치아바타',4000,NULL),(376,185,'바질토마토치즈치아바타',4500,NULL),(377,186,'버터떡',2000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_butterttok.jpg'),(378,186,'두바이쫀득쿠키',5800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_cookie.jpg'),(379,186,'두바이대빵쫀득쿠키',9900,NULL),(380,186,'키티마들렌케이크',39800,NULL),(381,186,'키티마들렌',4200,NULL),(382,186,'곰돌이 쿠키케이크(홀사이즈)',39900,NULL),(383,186,'레몬곰돌렌',3800,NULL),(384,186,'바스크치즈케이크',6900,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_basque_cheesecake.jpg'),(385,186,'두바이 초코가또',9900,NULL),(386,187,'소금버터빵',3000,NULL),(387,187,'에그타르트',3800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_eggtart.jpg'),(388,187,'올리브 치아바타',3500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_olive_ciabatta.jpg'),(389,187,'까눌레',2500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_canele.jpg'),(390,187,'크루아상',3500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_croissant.jpg'),(391,187,'아몬드 크루아상',5000,NULL),(392,188,'소금빵',3000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_saltbread.jpg'),(393,188,'에그스콘',3700,NULL),(394,188,'명란소금빵',3700,NULL),(395,188,'잠봉소금빵',4500,NULL),(396,188,'크루아상',3700,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_croissant.jpg'),(397,188,'아몬드크루아상',4500,NULL),(398,188,'빵오쇼콜라',3800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_pain_au_chocolat.jpg'),(399,188,'퀸아망',3800,NULL),(400,189,'비건 가또 케이크',10500,NULL),(401,189,'비건 까눌레',3500,NULL),(402,189,'비건 두이크 (떠먹는 케이크!)',9600,NULL),(403,189,'비건 치즈케이크',10500,NULL),(404,189,'비건 쌀시트 케이크',10500,NULL),(405,189,'비건 치즈바',7600,NULL),(406,189,'비건 두라우니 (브라우니)',5800,NULL),(407,189,'비건 두유 그릭요거트 - 두거트!',0,NULL),(408,189,'비건 마늘 떡볶이 밀키트',9900,NULL),(409,190,'버터떡',3500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_butterttok.jpg'),(410,190,'마로샌드',6500,NULL),(411,190,'소금빵',3000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_saltbread.jpg'),(412,190,'두바이쫀득쿠키 1set',11000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_cookie.jpg'),(413,190,'쫀득빵',5000,NULL),(414,191,'조각케이크',6900,NULL),(415,191,'롤케이크 1호',27500,NULL),(416,191,'미드나잇아워티(디카페인)',5800,NULL),(417,191,'프렌치얼그레이',5800,NULL),(418,191,'바닐라빈라떼',5800,NULL),(419,191,'카페라떼',5200,NULL),(420,191,'아메리카노',4600,NULL),(421,191,'롤케이크 2호',54300,NULL),(422,192,'크림바닐라',6000,NULL),(423,192,'얼그레이밀크티 (pack)',5000,NULL),(424,192,'토마토바질소다',6000,NULL),(425,192,'보닛밤 두유요거트',6000,NULL),(426,192,'놈놈폼폼2 apple brie sandwich',10000,NULL),(427,192,'천원의 행벅(오늘의 과일)',1000,NULL),(428,192,'놈놈폼폼 샌드위치+아메리카노',10500,NULL),(429,192,'놈놈폼폼샌드위치2EA + 아메리카노 + 서비스음료',18500,NULL),(430,193,'두바이 피초수건 케이크',18000,NULL),(431,193,'두바이 우유수건 케이크',17000,NULL),(432,193,'버터떡 2ea',3600,NULL),(433,193,'두바이 쫀득쿠키',5600,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_cookie.jpg'),(434,193,'두바이 휘낭시에',5400,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_financier.jpg'),(435,193,'플레인 휘낭시에',2600,NULL),(436,193,'메도우 마가리타',6500,NULL),(437,193,'선샤인 라벤더 에이드',6500,NULL),(438,193,'아메리카노',5000,NULL),(439,194,'바스크 치즈 케이크 (1 piece)',6000,NULL),(440,194,'말차 테린느 (1 piece)',6000,NULL),(441,194,'바스크 치즈 케이크 (1호/홀)',26000,NULL),(442,194,'바닐라빈 에그타르트',3800,NULL),(443,194,'얼그레이 까눌레',3200,NULL),(444,194,'말차 테린느 세트 (3 piece)',19500,NULL),(445,195,'에그타르트',3800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_eggtart.jpg'),(446,195,'프랭빵',5800,NULL),(447,195,'미트 파이',5500,NULL),(448,195,'크로아상 샌드위치',0,NULL),(449,195,'고구마 빵스퀴스',5000,NULL),(450,195,'아몬드크로아상',5000,NULL),(451,195,'참치 올리브 키쉬',7500,NULL),(452,195,'딸기 브리오슈',5000,NULL),(453,196,'버터떡',6000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_butterttok.jpg'),(454,196,'두바이 쫀득쿠키',4900,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_dubai_cookie.jpg'),(455,196,'흑임자 쫀득쿠키',4100,NULL),(456,196,'유자딸기 (시즌한정)',0,NULL),(457,196,'무화과타르트 (시즌 한정)',0,NULL),(458,196,'슈가비치 (시즌 한정)',0,NULL),(459,196,'옥수수 (시즌 한정)',0,NULL),(460,196,'오미자 몽블랑 (시즌 한정)',0,NULL),(461,196,'율무 (시즌 한정)',0,NULL),(462,197,'버터떡',3600,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_butterttok.jpg'),(463,197,'초코바게트',7000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(464,197,'밤파이',3900,NULL),(465,197,'슈크림',3700,NULL),(466,197,'밤식빵',11000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_chestnut_bread.jpg'),(467,197,'쿠인아망',4800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_kouign_amann.jpg'),(468,197,'다쿠아즈',3600,NULL),(469,197,'후렌치파이',6000,NULL),(470,197,'애플파이',4900,NULL),(471,198,'호두 크랜베리 깜빠뉴',5400,NULL),(472,198,'크루아상',3800,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_croissant.jpg'),(473,198,'플레인 스콘',4000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_plain_scone.jpg'),(474,198,'빵 오 누텔라',5400,NULL),(475,198,'소시지빵',5100,NULL),(476,198,'실장님 스페셜(황도)',4300,NULL),(477,198,'블루베리 파이',4800,NULL),(478,198,'단팥빵',2700,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_danpatbbang.jpg'),(479,198,'카스타드 크림빵',2400,NULL),(480,198,'한입 쿠키',5500,NULL),(481,199,'바게트',4500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(482,199,'호두잡곡식빵',5000,NULL),(483,199,'오렌지필 깜빠뉴',4000,NULL),(484,199,'호밀100%오렌지',8000,NULL),(485,199,'치아바타',4000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_olive_ciabatta.jpg'),(486,199,'호밀식빵',5000,NULL),(487,199,'바게트 에피',4000,NULL),(488,199,'포카치아',4000,NULL),(489,199,'밤 네모',4000,NULL),(490,199,'쑥 깜빠뉴',4000,NULL),(491,199,'바질치즈브레드',4000,NULL),(492,199,'화이트식빵',4500,NULL),(493,200,'몽블랑',0,NULL),(494,200,'바게트샌드위치',0,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_baguette.jpg'),(495,200,'마늘바게트',0,NULL),(496,200,'소금빵',0,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_saltbread.jpg'),(497,200,'연유바게트',0,NULL),(498,200,'연유라우겐',0,NULL),(499,200,'어니언킹',0,NULL),(500,200,'에스프레소',3800,NULL),(501,200,'아메리카노',4500,NULL),(502,200,'카페라떼',5200,NULL),(503,200,'제주당근주스',6500,NULL),(504,201,'구로칸토 슈니빵',28000,NULL),(505,201,'다크비쇼',22000,NULL),(506,201,'통팥빵',3300,NULL),(507,201,'단팥빵',2900,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_danpatbbang.jpg'),(508,201,'고소한 맛 사라다빵',6000,NULL),(509,201,'크림빵',3300,NULL),(510,201,'초콜릿빵',3300,NULL),(511,201,'크로와상',4500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_croissant.jpg'),(512,201,'초코크로와상',5500,NULL),(513,202,'1등 바게트',3900,NULL),(514,202,'통밤식빵',8900,NULL),(515,202,'군밤파이',4200,NULL),(516,202,'통딸기 생크림 케이크',59000,NULL),(517,202,'카이막',6900,NULL),(518,202,'티슈브레드',7900,NULL),(519,202,'월넛브레드',6900,NULL),(520,202,'누룽지빵',5900,NULL),(521,202,'무화과 크림치즈',6800,NULL),(522,203,'카시스 포요테',5500,NULL),(523,203,'플렝 파리지엥',7000,NULL),(524,203,'쇼숑오쁨',6500,NULL),(525,203,'빵스퀴스',6000,NULL),(526,203,'빵오쇼콜라',6000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_pain_au_chocolat.jpg'),(527,203,'초코 브리오슈',5500,NULL),(528,203,'쿠인아망',5000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_kouign_amann.jpg'),(529,203,'까눌레',4000,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_canele.jpg'),(530,203,'아몬드 크로와상',7500,NULL),(531,203,'크로와상',5500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_croissant.jpg'),(532,204,'식빵',15000,NULL),(533,204,'깜빠뉴',10000,NULL),(534,204,'빵오쇼콜라',4500,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_pain_au_chocolat.jpg'),(535,204,'크로와상',4100,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_croissant.jpg'),(536,204,'크랜베리 스콘',3700,NULL),(537,204,'플레인 스콘',3700,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_plain_scone.jpg'),(538,204,'치아바타',3700,'https://storage.googleapis.com/ovenroad-a0dc3.firebasestorage.app/menu/menu_olive_ciabatta.jpg'),(539,204,'화이트 치아바타',3300,NULL),(540,204,'스틱 브레첼',3500,NULL);
/*!40000 ALTER TABLE `place_menu` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 18] place_review - 빵집 리뷰 테이블
-- 사용자가 빵집에 남긴 리뷰 (별점 + 한줄평)
-- =============================================================

DROP TABLE IF EXISTS `place_review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `place_review` (
  `REVIEW_NUM` int NOT NULL AUTO_INCREMENT,                       -- 리뷰 번호
  `PLACE_NUM` int NOT NULL,                                       -- 어떤 빵집에 대한 리뷰인지
  `USER_NUM` int NOT NULL,                                        -- 리뷰 쓴 사람 번호
  `RATING` tinyint DEFAULT NULL,                                  -- 별점 (1~5점)
  `CONTENT` text COLLATE utf8mb4_unicode_ci,                      -- 리뷰 내용
  `CREATED_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,        -- 리뷰 작성 시간
  PRIMARY KEY (`REVIEW_NUM`),
  KEY `PLACE_NUM` (`PLACE_NUM`),
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `place_review_ibfk_1` FOREIGN KEY (`PLACE_NUM`) REFERENCES `places` (`PLACE_NUM`) ON DELETE CASCADE,
  CONSTRAINT `place_review_ibfk_2` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ place_review 데이터 (리뷰 6개가 있어!)

LOCK TABLES `place_review` WRITE;
/*!40000 ALTER TABLE `place_review` DISABLE KEYS */;
INSERT INTO `place_review` VALUES (1,160,2,4,'굳','2026-03-24 03:14:36'),(2,160,6,5,'너무 맛있어요','2026-03-24 06:49:25'),(3,198,6,3,'굳','2026-03-24 12:10:11'),(4,195,6,3,'좋아요','2026-03-24 13:49:34'),(5,194,6,2,'여기는 가격이 비싸요','2026-03-24 13:49:48'),(6,187,6,4,'....','2026-03-24 13:50:00');
/*!40000 ALTER TABLE `place_review` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 19] places - 장소(빵집) 테이블 (핵심!)
-- 모든 빵집 정보가 여기에 있어! (이름, 주소, 위도, 경도)
-- 위도/경도는 네이버 지도에 빵집 위치를 표시할 때 사용해!
-- decimal(10,7) = 소수점 7자리까지 저장 (지도 좌표는 정밀해야 하니까!)
-- =============================================================

DROP TABLE IF EXISTS `places`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `places` (
  `PLACE_NUM` int NOT NULL AUTO_INCREMENT,                        -- 장소 번호
  `PLACE_NAME` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,  -- 빵집 이름
  `ADDRESS` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL, -- 빵집 주소
  `LATITUDE` decimal(10,7) DEFAULT NULL,                          -- 위도 (세로 위치, 예: 37.5459540)
  `LONGITUDE` decimal(10,7) DEFAULT NULL,                         -- 경도 (가로 위치, 예: 126.9449403)
  PRIMARY KEY (`PLACE_NUM`)
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ places 데이터 (서울 빵집 68곳! 마포, 강남, 송파, 종로 등 다양한 지역)

LOCK TABLES `places` WRITE;
/*!40000 ALTER TABLE `places` DISABLE KEYS */;
INSERT INTO `places` VALUES (137,'립하버','서울특별시 마포구 백범로24길 11-4',37.5459540,126.9449403),(138,'밀갸또 교대점','서울특별시 서초구 서초대로58길 37',37.4931396,127.0181536),(139,'노틀던','서울 성동구 서울숲2길 11 1층',37.5473831,127.0400308),(140,'청아함','서울 강서구 공항대로 206 나인스퀘어 6층 604호',37.5588935,126.8302728),(141,'버터베이커리 연남','서울 마포구 동교로 226',37.5600345,126.9240307),(142,'버터베이커리 망원','서울 마포구 월드컵로 65 1층',37.5548618,126.9108693),(143,'브레드피트','서울 영등포구 국제금융로 86 롯데캐슬아이비 지하1층 133호',37.5202061,126.9318000),(144,'갈릭보이 광장시장','서울 종로구 창경궁로 88 1층 46호',37.5701196,126.9997990),(145,'솔트24 혜화본점','서울 종로구 동숭길 36 1층',37.5798100,127.0042569),(146,'하이그라운드제빵소','서울 강북구 삼양로181길 161',37.6702870,127.0073704),(147,'하트티라미수 더현대서울점','서울 영등포구 여의대로 108 더현대서울 지하1층',37.5251913,126.9291128),(148,'하트티라미수 압구정 갤러리아점','서울특별시 강남구 압구정로 343 지하1층',37.5284754,127.0400527),(149,'방글','서울 성동구 성덕정15길 5-1 1층 103호',37.5381927,127.0536669),(150,'레브두','서울 송파구 백제고분로45길 19 2층 레브두서울',37.5097692,127.1093192),(151,'메종알리스','서울 강남구 삼성로119길 14 주호빌딩',37.5160373,127.0503186),(152,'트레스드','서울 송파구 백제고분로15길 50 1층',37.5097885,127.0847475),(153,'본노엘 성수점','서울특별시 성동구 상원길 64 1층',37.5497473,127.0480097),(154,'프레드므아 청담','서울특별시 강남구 선릉로148길 52 지상 1층',37.5228677,127.0438053),(155,'본노엘 답십리점','서울특별시 동대문구 전농로 75-18 1층',37.5717849,127.0562164),(156,'본노엘 왕십리점','서울특별시 성동구 고산자로2길 71 104호, 204호',37.5576515,127.0376230),(157,'본노엘 중계은행사거리점','서울특별시 노원구 한글비석로 245 1층 비-103호',37.6492608,127.0763611),(158,'뉴욕라츠오베이글스','서울 강남구 압구정로48길 28 뉴욕라츠오베이글스',37.5268616,127.0366172),(159,'수밀 블랑제리','서울 구로구 중앙로 100 1층 103호 수밀 블랑제리',37.5063537,126.8606125),(160,'세빠띠','서울 마포구 동교로25길 53 1층 세빠띠',37.5590629,126.9201538),(161,'푸하하크림빵','서울 마포구 양화로19길 22-25 1층',37.5589837,126.9244239),(162,'어글리베이커리','서울 마포구 월드컵로13길 73 1층 어글리 베이커리',37.5550353,126.9060610),(163,'빈스링','서울 노원구 상계로1길 54-4 상계동센트럴타워 지상1층 101호',37.6581575,127.0617212),(164,'아떼','서울특별시 강남구 삼성로103길 19 1층 ADDE',37.5099567,127.0530658),(165,'맨들러','서울 송파구 백제고분로 208 맨들러',37.5036220,127.0896619),(166,'쌀로상회 강동점','서울 강동구 고덕로61길 132',37.5605527,127.1515339),(167,'아오이토리','서울 마포구 와우산로29길 8 K.C빌딩',37.5547753,126.9294700),(168,'라프라','서울 종로구 자하문로 273 102호',37.5980060,126.9619287),(169,'오랑지 연남','서울 마포구 동교로38길 13 2층 오랑지',37.5620588,126.9250063),(170,'쭈롱베이커리','서울 마포구 동교로51길 81 1층',37.5659754,126.9225481),(171,'이오오','서울 마포구 망원로 6길 37 1층',37.5552830,126.9037876),(172,'어 슬라이스','서울 마포구 서강로11길 36-35 1층',37.5543148,126.9316568),(173,'유알티','서울 마포구 월드컵북로7길 34 1층',37.5577519,126.9161512),(174,'604서울','서울 마포구 동교로 49 정하빌딩 1층',37.5530880,126.9075819),(175,'고드니 망원점','서울 마포구 포은로 108 1층',37.5566602,126.9047732),(176,'고드니 마곡본점','서울 강서구 마곡중앙로 161-1 캐슬파크 2층 220, 230호',37.5678657,126.8274534),(177,'고미디저트 연남점','서울 마포구 동교로38안길 11 1.5층',37.5623751,126.9248397),(178,'녹녹','서울 마포구 성미산로 139 1층,2층 녹녹',37.5638429,126.9219330),(179,'Osds 연남','서울 마포구 성미산로22길 23 1층, 2층',37.5619914,126.9213271),(180,'모뎐','서울 마포구 연남로1길 50 1층',37.5597533,126.9204635),(181,'몰리하우스 연남','서울 마포구 동교로38길 33-16 2층',37.5618738,126.9263423),(182,'수더분','서울 마포구 백범로 152 202동 상가 이면도로',37.5447477,126.9482582),(183,'코코리코','서울 마포구 동교로39길 4 1층',37.5623180,126.9240560),(184,'돌체디앤','서울 마포구 월드컵로17길 61 1층/중간층',37.5547022,126.9076704),(185,'클로버베이커리','서울 마포구 방울내로 42 1층 클로버베이커리',37.5588290,126.9005520),(186,'유메이크쿠키','서울 마포구 연남로11길 30 1층',37.5654681,126.9174023),(187,'밀로밀','서울 마포구 희우정로10길 9 1층',37.5528763,126.9044986),(188,'구미가당','서울 마포구 포은로 75 1층',37.5538237,126.9055679),(189,'두두리두팡 망원본점','서울 마포구 월드컵로23길 19 1층 두두리두팡',37.5569072,126.9079195),(190,'마로스베이크하우스','서울 마포구 희우정로 94 1층',37.5539359,126.9024190),(191,'진켈라젤로 치즈케이크','서울 마포구 독막로8길 10 조현빌딩 1층 진켈란젤로',37.5475086,126.9179885),(192,'레귤러서비스','서울 마포구 월드컵로25길 58 1층 110호 해남공판장 건너편',37.5579535,126.9042804),(193,'하유 연남본점','서울 마포구 동교로51길 13 1층',37.5647660,126.9259832),(194,'바이어리셔 → 성수로 이사한다함','서울 마포구 망원로1길 22 망원 한강공원에서 도보 5분 거리에 있습니다.',37.5573927,126.9000266),(195,'비엔누아즈리 리에','서울 마포구 월드컵북로5길 22 1층',37.5570809,126.9175086),(196,'딥스 파티세리','서울 마포구 성미산로29안길 19-4 1층',37.5655906,126.9233390),(197,'리치몬드 과자점','서울특별시 마포구 월드컵북로 86',37.5614143,126.9156201),(198,'프릳츠','서울특별시 마포구 새창로2길 17',37.5410850,126.9490492),(199,'오월의 종','서울특별시 용산구 이태원로45길 34',37.5366101,126.9978458),(200,'김영모과자점','서울특별시 서초구 효령로 403 서초그랑몰 102호',37.4889156,127.0277492),(201,'나폴레옹과자점','서울특별시 성북구 성북로 7 1층',37.5889000,127.0050617),(202,'르빵','서울특별시 송파구 백제고분로41길 12 향나무빌딩',37.5072092,127.1081825),(203,'크레미엘','서울특별시 서초구 양재천로21길 3 디와이빌딩',37.4758045,127.0391511),(204,'폴앤폴리나','서울특별시 서대문구 연희로11길 56',37.5688866,126.9290707);
/*!40000 ALTER TABLE `places` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 20] question - 1:1 문의 테이블
-- 사용자가 관리자에게 보내는 문의 (답변은 answer 테이블에!)
-- STATUS: 0이면 답변 대기, 1이면 답변 완료
-- =============================================================

DROP TABLE IF EXISTS `question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question` (
  `QUESTION_NUM` int NOT NULL AUTO_INCREMENT,                     -- 문의 번호
  `USER_NUM` int NOT NULL,                                        -- 문의한 사람 번호
  `TITLE` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,       -- 문의 제목
  `CONTENT` text COLLATE utf8mb4_unicode_ci,                      -- 문의 내용
  `STATUS` tinyint NOT NULL DEFAULT '0',                          -- 상태 (0: 답변 대기중, 1: 답변 완료)
  `CREATED_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,        -- 문의 시간
  PRIMARY KEY (`QUESTION_NUM`),
  KEY `USER_NUM` (`USER_NUM`),
  CONSTRAINT `question_ibfk_1` FOREIGN KEY (`USER_NUM`) REFERENCES `user` (`USER_NUM`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ question 데이터 (아직 문의가 없어!)

LOCK TABLES `question` WRITE;
/*!40000 ALTER TABLE `question` DISABLE KEYS */;
/*!40000 ALTER TABLE `question` ENABLE KEYS */;
UNLOCK TABLES;

-- =============================================================
-- [테이블 21] user - 회원 테이블 (가장 중요한 테이블!)
-- 모든 회원 정보가 여기에 있어! 일반 회원가입 + 소셜 로그인(네이버, 카카오) 둘 다 지원!
-- UNIQUE KEY = 중복 불가! (같은 닉네임, 같은 이메일, 같은 ID로는 가입 못 해)
-- =============================================================

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `USER_NUM` int NOT NULL AUTO_INCREMENT,                         -- 회원 번호 (자동 증가, 이게 진짜 고유 번호!)
  `ID` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,       -- 로그인 ID (소셜 로그인은 NULL일 수 있어)
  `USER_PW` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL, -- 비밀번호 (bcrypt로 암호화됨! 원래 비밀번호는 안 보여)
  `NAME` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,         -- 실명
  `NICKNAME` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,     -- 닉네임 (화면에 보이는 이름)
  `EMAIL` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,       -- 이메일
  `GRADE` tinyint NOT NULL DEFAULT '0',                           -- 등급 (0: 일반, 1: 관리자 등)
  `PROFILE_IMAGE` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL, -- 프로필 사진 URL
  `SOCIAL_TYPE` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,    -- 소셜 로그인 종류 (naver, kakao)
  `SOCIAL_ID` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,     -- 소셜 로그인 고유 ID
  PRIMARY KEY (`USER_NUM`),                                       -- 기본키: 회원 번호가 대장!
  UNIQUE KEY `NICKNAME` (`NICKNAME`),                             -- 닉네임은 중복 안 돼!
  UNIQUE KEY `EMAIL` (`EMAIL`),                                   -- 이메일도 중복 안 돼!
  UNIQUE KEY `ID` (`ID`)                                          -- 아이디도 중복 안 돼!
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- ↓ user 데이터 (회원 2명: 네이버 로그인 홍길동, 카카오 로그인 김영운)

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (2,'asder','$2b$10$O18WolRULMqDJBWM4tIwQORs8kb8pA80wipx6V7pWGF0FnNevmOMa','홍길동','홍길동1','dean414@naver.com',0,'https://ssl.pstatic.net/static/pwe/address/img_profile.png','naver','OiuIT3mWPV3CpWjc51zaRkhRZ0UiIdIld71mV_gzitk'),(6,NULL,NULL,'김영운','김영운','kakao_4809879187@kakao.temp',0,'http://img1.kakaocdn.net/thumb/R640x640.q70/?fname=http://t1.kakaocdn.net/account_images/default_profile.jpeg','kakao','4809879187');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
-- ↓↓↓ 아래는 맨 처음에 바꿔놨던 설정들을 원래대로 되돌리는 부분이야 ↓↓↓
-- (파일 위에서 백업해뒀던 원래 설정값으로 복원!)

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;                          -- 시간대 원래대로
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;                            -- SQL 모드 원래대로
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;        -- 외래키 체크 다시 켜!
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;                  -- 중복 체크 다시 켜!
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;     -- 문자셋 원래대로
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;   -- 결과 문자셋 원래대로
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;     -- 정렬 규칙 원래대로
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;                          -- 경고 메시지 다시 보여줘

-- 끝! 백업 완료 시간: 2026-03-25 10:03:06
-- Dump completed on 2026-03-25 10:03:06
