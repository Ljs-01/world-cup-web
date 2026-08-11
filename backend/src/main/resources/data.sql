SET NAMES utf8mb4;
-- Teams: 48 teams, 12 groups (A-L), 4 teams per group
INSERT INTO teams (id, name, fifa_code, flag_url, group_name) VALUES
-- Group A
(1,  '墨西哥',       'MEX', '/flags/mex.png', 'A'),
(2,  '南非',         'RSA', '/flags/rsa.png', 'A'),
(3,  '韩国',         'KOR', '/flags/kor.png', 'A'),
(4,  '捷克',         'CZE', '/flags/cze.png', 'A'),
-- Group B
(5,  '瑞士',         'SUI', '/flags/sui.png', 'B'),
(6,  '加拿大',       'CAN', '/flags/can.png', 'B'),
(7,  '波黑',         'BIH', '/flags/bih.png', 'B'),
(8,  '卡塔尔',       'QAT', '/flags/qat.png', 'B'),
-- Group C
(9,  '巴西',         'BRA', '/flags/bra.png', 'C'),
(10, '摩洛哥',       'MAR', '/flags/mar.png', 'C'),
(11, '苏格兰',       'SCO', '/flags/sco.png', 'C'),
(12, '海地',         'HAI', '/flags/hai.png', 'C'),
-- Group D
(13, '美国',         'USA', '/flags/usa.png', 'D'),
(14, '澳大利亚',     'AUS', '/flags/aus.png', 'D'),
(15, '巴拉圭',       'PAR', '/flags/par.png', 'D'),
(16, '土耳其',       'TUR', '/flags/tur.png', 'D'),
-- Group E
(17, '德国',         'GER', '/flags/ger.png', 'E'),
(18, '科特迪瓦',     'CIV', '/flags/civ.png', 'E'),
(19, '厄瓜多尔',     'ECU', '/flags/ecu.png', 'E'),
(20, '库拉索',       'CUW', '/flags/cuw.png', 'E'),
-- Group F
(21, '荷兰',         'NED', '/flags/ned.png', 'F'),
(22, '日本',         'JPN', '/flags/jpn.png', 'F'),
(23, '瑞典',         'SWE', '/flags/swe.png', 'F'),
(24, '突尼斯',       'TUN', '/flags/tun.png', 'F'),
-- Group G
(25, '比利时',       'BEL', '/flags/bel.png', 'G'),
(26, '埃及',         'EGY', '/flags/egy.png', 'G'),
(27, '伊朗',         'IRN', '/flags/irn.png', 'G'),
(28, '新西兰',       'NZL', '/flags/nzl.png', 'G'),
-- Group H
(29, '西班牙',       'ESP', '/flags/esp.png', 'H'),
(30, '佛得角',       'CPV', '/flags/cpv.png', 'H'),
(31, '乌拉圭',       'URU', '/flags/uru.png', 'H'),
(32, '沙特阿拉伯',   'KSA', '/flags/ksa.png', 'H'),
-- Group I
(33, '法国',         'FRA', '/flags/fra.png', 'I'),
(34, '挪威',         'NOR', '/flags/nor.png', 'I'),
(35, '塞内加尔',     'SEN', '/flags/sen.png', 'I'),
(36, '伊拉克',       'IRQ', '/flags/irq.png', 'I'),
-- Group J
(37, '阿根廷',       'ARG', '/flags/arg.png', 'J'),
(38, '奥地利',       'AUT', '/flags/aut.png', 'J'),
(39, '阿尔及利亚',   'ALG', '/flags/alg.png', 'J'),
(40, '约旦',         'JOR', '/flags/jor.png', 'J'),
-- Group K
(41, '哥伦比亚',     'COL', '/flags/col.png', 'K'),
(42, '葡萄牙',       'POR', '/flags/por.png', 'K'),
(43, '刚果(金)',     'COD', '/flags/cod.png', 'K'),
(44, '乌兹别克斯坦', 'UZB', '/flags/uzb.png', 'K'),
-- Group L
(45, '英格兰',       'ENG', '/flags/eng.png', 'L'),
(46, '克罗地亚',     'CRO', '/flags/cro.png', 'L'),
(47, '加纳',         'GHA', '/flags/gha.png', 'L'),
(48, '巴拿马',       'PAN', '/flags/pan.png', 'L');

-- ============================================================
-- Group stage matches (72 matches, IDs 1-72)
-- ============================================================

-- Group A (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(1,  1,  2,  'GROUP', 'A', '2026-06-11 20:00:00', 'FINISHED', 2, 0, 'HOME'),
(2,  3,  4,  'GROUP', 'A', '2026-06-12 17:00:00', 'FINISHED', 2, 1, 'HOME'),
(3,  4,  2,  'GROUP', 'A', '2026-06-18 17:00:00', 'FINISHED', 1, 1, 'DRAW'),
(4,  1,  3,  'GROUP', 'A', '2026-06-19 20:00:00', 'FINISHED', 1, 0, 'HOME'),
(5,  4,  1,  'GROUP', 'A', '2026-06-25 17:00:00', 'FINISHED', 0, 3, 'AWAY'),
(6,  2,  3,  'GROUP', 'A', '2026-06-25 17:00:00', 'FINISHED', 1, 0, 'HOME');

-- Group B (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(7,  6,  7,  'GROUP', 'B', '2026-06-12 20:00:00', 'FINISHED', 1, 1, 'DRAW'),
(8,  8,  5,  'GROUP', 'B', '2026-06-13 17:00:00', 'FINISHED', 1, 1, 'DRAW'),
(9,  5,  7,  'GROUP', 'B', '2026-06-18 20:00:00', 'FINISHED', 4, 1, 'HOME'),
(10, 6,  8,  'GROUP', 'B', '2026-06-18 20:00:00', 'FINISHED', 6, 0, 'HOME'),
(11, 7,  8,  'GROUP', 'B', '2026-06-24 17:00:00', 'FINISHED', 3, 1, 'HOME'),
(12, 5,  6,  'GROUP', 'B', '2026-06-24 17:00:00', 'FINISHED', 2, 1, 'HOME');

-- Group C (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(13, 9,  10, 'GROUP', 'C', '2026-06-13 20:00:00', 'FINISHED', 1, 1, 'DRAW'),
(14, 12, 11, 'GROUP', 'C', '2026-06-14 17:00:00', 'FINISHED', 0, 1, 'AWAY'),
(15, 11, 10, 'GROUP', 'C', '2026-06-19 17:00:00', 'FINISHED', 0, 1, 'AWAY'),
(16, 9,  12, 'GROUP', 'C', '2026-06-20 20:00:00', 'FINISHED', 3, 0, 'HOME'),
(17, 10, 12, 'GROUP', 'C', '2026-06-24 20:00:00', 'FINISHED', 4, 2, 'HOME'),
(18, 11, 9,  'GROUP', 'C', '2026-06-24 20:00:00', 'FINISHED', 0, 3, 'AWAY');

-- Group D (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(19, 13, 15, 'GROUP', 'D', '2026-06-13 17:00:00', 'FINISHED', 4, 1, 'HOME'),
(20, 14, 16, 'GROUP', 'D', '2026-06-14 20:00:00', 'FINISHED', 2, 0, 'HOME'),
(21, 13, 14, 'GROUP', 'D', '2026-06-19 17:00:00', 'FINISHED', 2, 0, 'HOME'),
(22, 16, 15, 'GROUP', 'D', '2026-06-20 17:00:00', 'FINISHED', 0, 1, 'AWAY'),
(23, 15, 14, 'GROUP', 'D', '2026-06-26 20:00:00', 'FINISHED', 0, 0, 'DRAW'),
(24, 16, 13, 'GROUP', 'D', '2026-06-26 20:00:00', 'FINISHED', 3, 2, 'HOME');

-- Group E (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(25, 17, 20, 'GROUP', 'E', '2026-06-14 17:00:00', 'FINISHED', 7, 1, 'HOME'),
(26, 18, 19, 'GROUP', 'E', '2026-06-14 17:00:00', 'FINISHED', 1, 0, 'HOME'),
(27, 19, 20, 'GROUP', 'E', '2026-06-21 17:00:00', 'FINISHED', 0, 0, 'DRAW'),
(28, 17, 18, 'GROUP', 'E', '2026-06-20 20:00:00', 'FINISHED', 2, 1, 'HOME'),
(29, 20, 18, 'GROUP', 'E', '2026-06-25 20:00:00', 'FINISHED', 0, 2, 'AWAY'),
(30, 19, 17, 'GROUP', 'E', '2026-06-25 20:00:00', 'FINISHED', 2, 1, 'HOME');

-- Group F (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(31, 21, 22, 'GROUP', 'F', '2026-06-14 20:00:00', 'FINISHED', 2, 2, 'DRAW'),
(32, 23, 24, 'GROUP', 'F', '2026-06-15 17:00:00', 'FINISHED', 5, 1, 'HOME'),
(33, 21, 23, 'GROUP', 'F', '2026-06-20 17:00:00', 'FINISHED', 5, 1, 'HOME'),
(34, 24, 22, 'GROUP', 'F', '2026-06-21 20:00:00', 'FINISHED', 0, 4, 'AWAY'),
(35, 22, 23, 'GROUP', 'F', '2026-06-25 17:00:00', 'FINISHED', 1, 1, 'DRAW'),
(36, 24, 21, 'GROUP', 'F', '2026-06-25 17:00:00', 'FINISHED', 1, 3, 'AWAY');

-- Group G (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(37, 25, 26, 'GROUP', 'G', '2026-06-15 20:00:00', 'FINISHED', 1, 1, 'DRAW'),
(38, 27, 28, 'GROUP', 'G', '2026-06-16 17:00:00', 'FINISHED', 2, 2, 'DRAW'),
(39, 25, 27, 'GROUP', 'G', '2026-06-21 17:00:00', 'FINISHED', 0, 0, 'DRAW'),
(40, 28, 26, 'GROUP', 'G', '2026-06-22 20:00:00', 'FINISHED', 1, 3, 'AWAY'),
(41, 26, 27, 'GROUP', 'G', '2026-06-27 20:00:00', 'FINISHED', 1, 1, 'DRAW'),
(42, 28, 25, 'GROUP', 'G', '2026-06-27 20:00:00', 'FINISHED', 1, 5, 'AWAY');

-- Group H (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(43, 29, 30, 'GROUP', 'H', '2026-06-15 17:00:00', 'FINISHED', 0, 0, 'DRAW'),
(44, 32, 31, 'GROUP', 'H', '2026-06-15 17:00:00', 'FINISHED', 1, 1, 'DRAW'),
(45, 29, 32, 'GROUP', 'H', '2026-06-21 20:00:00', 'FINISHED', 4, 0, 'HOME'),
(46, 31, 30, 'GROUP', 'H', '2026-06-21 20:00:00', 'FINISHED', 2, 2, 'DRAW'),
(47, 30, 32, 'GROUP', 'H', '2026-06-27 17:00:00', 'FINISHED', 0, 0, 'DRAW'),
(48, 31, 29, 'GROUP', 'H', '2026-06-27 17:00:00', 'FINISHED', 0, 1, 'AWAY');

-- Group I (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(49, 33, 35, 'GROUP', 'I', '2026-06-16 20:00:00', 'FINISHED', 3, 1, 'HOME'),
(50, 36, 34, 'GROUP', 'I', '2026-06-16 20:00:00', 'FINISHED', 1, 4, 'AWAY'),
(51, 33, 36, 'GROUP', 'I', '2026-06-22 17:00:00', 'FINISHED', 3, 0, 'HOME'),
(52, 34, 35, 'GROUP', 'I', '2026-06-23 20:00:00', 'FINISHED', 3, 2, 'HOME'),
(53, 34, 33, 'GROUP', 'I', '2026-06-26 20:00:00', 'FINISHED', 1, 4, 'AWAY'),
(54, 35, 36, 'GROUP', 'I', '2026-06-26 20:00:00', 'FINISHED', 5, 0, 'HOME');

-- Group J (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(55, 37, 39, 'GROUP', 'J', '2026-06-17 20:00:00', 'FINISHED', 3, 0, 'HOME'),
(56, 38, 40, 'GROUP', 'J', '2026-06-17 20:00:00', 'FINISHED', 3, 1, 'HOME'),
(57, 37, 38, 'GROUP', 'J', '2026-06-22 20:00:00', 'FINISHED', 2, 0, 'HOME'),
(58, 40, 39, 'GROUP', 'J', '2026-06-23 17:00:00', 'FINISHED', 1, 2, 'AWAY'),
(59, 39, 38, 'GROUP', 'J', '2026-06-28 20:00:00', 'FINISHED', 3, 3, 'DRAW'),
(60, 40, 37, 'GROUP', 'J', '2026-06-28 20:00:00', 'FINISHED', 1, 3, 'AWAY');

-- Group K (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(61, 42, 43, 'GROUP', 'K', '2026-06-17 17:00:00', 'FINISHED', 1, 1, 'DRAW'),
(62, 44, 41, 'GROUP', 'K', '2026-06-18 17:00:00', 'FINISHED', 1, 3, 'AWAY'),
(63, 42, 44, 'GROUP', 'K', '2026-06-23 20:00:00', 'FINISHED', 5, 0, 'HOME'),
(64, 41, 43, 'GROUP', 'K', '2026-06-24 17:00:00', 'FINISHED', 1, 0, 'HOME'),
(65, 41, 42, 'GROUP', 'K', '2026-06-27 17:00:00', 'FINISHED', 0, 0, 'DRAW'),
(66, 43, 44, 'GROUP', 'K', '2026-06-27 17:00:00', 'FINISHED', 3, 1, 'HOME');

-- Group L (6 matches)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(67, 45, 46, 'GROUP', 'L', '2026-06-17 17:00:00', 'FINISHED', 4, 2, 'HOME'),
(68, 47, 48, 'GROUP', 'L', '2026-06-17 17:00:00', 'FINISHED', 1, 0, 'HOME'),
(69, 45, 47, 'GROUP', 'L', '2026-06-23 17:00:00', 'FINISHED', 0, 0, 'DRAW'),
(70, 48, 46, 'GROUP', 'L', '2026-06-23 17:00:00', 'FINISHED', 0, 1, 'AWAY'),
(71, 46, 47, 'GROUP', 'L', '2026-06-27 20:00:00', 'FINISHED', 2, 1, 'HOME'),
(72, 48, 45, 'GROUP', 'L', '2026-06-27 20:00:00', 'FINISHED', 0, 2, 'AWAY');

-- ============================================================
-- Knockout stage: Round of 32 (16 matches, IDs 73-88)
-- ============================================================
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(73, 2,  6,  'R32', NULL, '2026-06-29 17:00:00', 'FINISHED', 0, 1, 'AWAY'),
(74, 17, 15, 'R32', NULL, '2026-06-29 20:00:00', 'FINISHED', 1, 1, 'AWAY'),
(75, 21, 10, 'R32', NULL, '2026-06-30 17:00:00', 'FINISHED', 1, 1, 'AWAY'),
(76, 9,  22, 'R32', NULL, '2026-06-30 20:00:00', 'FINISHED', 2, 1, 'HOME'),
(77, 33, 23, 'R32', NULL, '2026-07-01 17:00:00', 'FINISHED', 3, 0, 'HOME'),
(78, 18, 34, 'R32', NULL, '2026-07-01 20:00:00', 'FINISHED', 1, 2, 'AWAY'),
(79, 1,  19, 'R32', NULL, '2026-06-29 17:00:00', 'FINISHED', 2, 0, 'HOME'),
(80, 45, 43, 'R32', NULL, '2026-06-30 20:00:00', 'FINISHED', 2, 1, 'HOME'),
(81, 13, 7,  'R32', NULL, '2026-07-01 17:00:00', 'FINISHED', 2, 0, 'HOME'),
(82, 25, 35, 'R32', NULL, '2026-07-01 20:00:00', 'FINISHED', 3, 2, 'HOME'),
(83, 42, 46, 'R32', NULL, '2026-06-30 17:00:00', 'FINISHED', 2, 1, 'HOME'),
(84, 29, 38, 'R32', NULL, '2026-07-02 20:00:00', 'FINISHED', 3, 0, 'HOME'),
(85, 5,  39, 'R32', NULL, '2026-07-02 17:00:00', 'FINISHED', 2, 0, 'HOME'),
(86, 37, 30, 'R32', NULL, '2026-07-02 20:00:00', 'FINISHED', 3, 2, 'HOME'),
(87, 41, 47, 'R32', NULL, '2026-06-29 20:00:00', 'FINISHED', 1, 0, 'HOME'),
(88, 14, 26, 'R32', NULL, '2026-07-02 17:00:00', 'FINISHED', 1, 1, 'AWAY');

-- ============================================================
-- Round of 16 (8 matches, IDs 89-96)
-- ============================================================
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(89, 15, 33, 'R16', NULL, '2026-07-04 20:00:00', 'FINISHED', 0, 1, 'AWAY'),
(90, 6,  10, 'R16', NULL, '2026-07-04 17:00:00', 'FINISHED', 0, 3, 'AWAY'),
(91, 9,  34, 'R16', NULL, '2026-07-05 20:00:00', 'FINISHED', 1, 2, 'AWAY'),
(92, 1,  45, 'R16', NULL, '2026-07-05 17:00:00', 'FINISHED', 2, 3, 'AWAY'),
(93, 42, 29, 'R16', NULL, '2026-07-06 20:00:00', 'FINISHED', 0, 1, 'AWAY'),
(94, 13, 25, 'R16', NULL, '2026-07-06 17:00:00', 'FINISHED', 1, 4, 'AWAY'),
(95, 37, 26, 'R16', NULL, '2026-07-03 20:00:00', 'FINISHED', 3, 2, 'HOME'),
(96, 5,  41, 'R16', NULL, '2026-07-03 17:00:00', 'FINISHED', 0, 0, 'HOME');

-- ============================================================
-- Quarterfinals (4 matches, IDs 97-100)
-- ============================================================
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(97, 33, 10, 'QF', NULL, '2026-07-08 20:00:00', 'FINISHED', 2, 0, 'HOME'),
(98, 29, 25, 'QF', NULL, '2026-07-08 17:00:00', 'FINISHED', 2, 1, 'HOME'),
(99, 34, 45, 'QF', NULL, '2026-07-09 20:00:00', 'FINISHED', 1, 2, 'AWAY'),
(100,37, 5,  'QF', NULL, '2026-07-09 17:00:00', 'FINISHED', 3, 1, 'HOME');

-- ============================================================
-- Semifinals (2 matches, IDs 101-102)
-- ============================================================
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(101,33, 29, 'SF', NULL, '2026-07-12 20:00:00', 'FINISHED', 0, 2, 'AWAY'),
(102,45, 37, 'SF', NULL, '2026-07-13 20:00:00', 'FINISHED', 1, 2, 'AWAY');

-- ============================================================
-- Third place match (ID 103)
-- ============================================================
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(103,33, 45, '3RD', NULL, '2026-07-18 20:00:00', 'FINISHED', 4, 6, 'AWAY');

-- ============================================================
-- Final (ID 104)
-- ============================================================
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(104,29, 37, 'FINAL', NULL, '2026-07-19 20:00:00', 'FINISHED', 1, 0, 'HOME');

-- ============================================================
-- Discussions for each match (104 threads)
-- ============================================================
INSERT INTO discussions (id, match_id, title, created_at) VALUES
-- Group A
(1,  1,  'Mexico vs South Africa - Group A',              '2026-06-10 12:00:00'),
(2,  2,  'South Korea vs Czechia - Group A',               '2026-06-11 12:00:00'),
(3,  3,  'Czechia vs South Africa - Group A',              '2026-06-17 12:00:00'),
(4,  4,  'Mexico vs South Korea - Group A',                '2026-06-18 12:00:00'),
(5,  5,  'Czechia vs Mexico - Group A',                    '2026-06-24 12:00:00'),
(6,  6,  'South Africa vs South Korea - Group A',          '2026-06-24 12:00:00'),
-- Group B
(7,  7,  'Canada vs Bosnia-Herzegovina - Group B',         '2026-06-11 12:00:00'),
(8,  8,  'Qatar vs Switzerland - Group B',                 '2026-06-12 12:00:00'),
(9,  9,  'Switzerland vs Bosnia-Herzegovina - Group B',    '2026-06-17 12:00:00'),
(10, 10, 'Canada vs Qatar - Group B',                      '2026-06-17 12:00:00'),
(11, 11, 'Bosnia-Herzegovina vs Qatar - Group B',          '2026-06-23 12:00:00'),
(12, 12, 'Switzerland vs Canada - Group B',                '2026-06-23 12:00:00'),
-- Group C
(13, 13, 'Brazil vs Morocco - Group C',                    '2026-06-12 12:00:00'),
(14, 14, 'Haiti vs Scotland - Group C',                    '2026-06-13 12:00:00'),
(15, 15, 'Scotland vs Morocco - Group C',                  '2026-06-18 12:00:00'),
(16, 16, 'Brazil vs Haiti - Group C',                      '2026-06-19 12:00:00'),
(17, 17, 'Morocco vs Haiti - Group C',                     '2026-06-23 12:00:00'),
(18, 18, 'Scotland vs Brazil - Group C',                   '2026-06-23 12:00:00'),
-- Group D
(19, 19, 'USA vs Paraguay - Group D',                      '2026-06-12 12:00:00'),
(20, 20, 'Australia vs Türkiye - Group D',                 '2026-06-13 12:00:00'),
(21, 21, 'USA vs Australia - Group D',                     '2026-06-18 12:00:00'),
(22, 22, 'Türkiye vs Paraguay - Group D',                  '2026-06-19 12:00:00'),
(23, 23, 'Paraguay vs Australia - Group D',                '2026-06-25 12:00:00'),
(24, 24, 'Türkiye vs USA - Group D',                       '2026-06-25 12:00:00'),
-- Group E
(25, 25, 'Germany vs Curaçao - Group E',                   '2026-06-13 12:00:00'),
(26, 26, 'Ivory Coast vs Ecuador - Group E',               '2026-06-13 12:00:00'),
(27, 27, 'Ecuador vs Curaçao - Group E',                   '2026-06-20 12:00:00'),
(28, 28, 'Germany vs Ivory Coast - Group E',               '2026-06-19 12:00:00'),
(29, 29, 'Curaçao vs Ivory Coast - Group E',               '2026-06-24 12:00:00'),
(30, 30, 'Ecuador vs Germany - Group E',                   '2026-06-24 12:00:00'),
-- Group F
(31, 31, 'Netherlands vs Japan - Group F',                 '2026-06-13 12:00:00'),
(32, 32, 'Sweden vs Tunisia - Group F',                    '2026-06-14 12:00:00'),
(33, 33, 'Netherlands vs Sweden - Group F',                '2026-06-19 12:00:00'),
(34, 34, 'Tunisia vs Japan - Group F',                     '2026-06-20 12:00:00'),
(35, 35, 'Japan vs Sweden - Group F',                      '2026-06-24 12:00:00'),
(36, 36, 'Tunisia vs Netherlands - Group F',               '2026-06-24 12:00:00'),
-- Group G
(37, 37, 'Belgium vs Egypt - Group G',                     '2026-06-14 12:00:00'),
(38, 38, 'Iran vs New Zealand - Group G',                  '2026-06-15 12:00:00'),
(39, 39, 'Belgium vs Iran - Group G',                      '2026-06-20 12:00:00'),
(40, 40, 'New Zealand vs Egypt - Group G',                 '2026-06-21 12:00:00'),
(41, 41, 'Egypt vs Iran - Group G',                        '2026-06-26 12:00:00'),
(42, 42, 'New Zealand vs Belgium - Group G',               '2026-06-26 12:00:00'),
-- Group H
(43, 43, 'Spain vs Cape Verde - Group H',                  '2026-06-14 12:00:00'),
(44, 44, 'Saudi Arabia vs Uruguay - Group H',              '2026-06-14 12:00:00'),
(45, 45, 'Spain vs Saudi Arabia - Group H',                '2026-06-20 12:00:00'),
(46, 46, 'Uruguay vs Cape Verde - Group H',                '2026-06-20 12:00:00'),
(47, 47, 'Cape Verde vs Saudi Arabia - Group H',           '2026-06-26 12:00:00'),
(48, 48, 'Uruguay vs Spain - Group H',                     '2026-06-26 12:00:00'),
-- Group I
(49, 49, 'France vs Senegal - Group I',                    '2026-06-15 12:00:00'),
(50, 50, 'Iraq vs Norway - Group I',                       '2026-06-15 12:00:00'),
(51, 51, 'France vs Iraq - Group I',                       '2026-06-21 12:00:00'),
(52, 52, 'Norway vs Senegal - Group I',                    '2026-06-22 12:00:00'),
(53, 53, 'Norway vs France - Group I',                     '2026-06-25 12:00:00'),
(54, 54, 'Senegal vs Iraq - Group I',                      '2026-06-25 12:00:00'),
-- Group J
(55, 55, 'Argentina vs Algeria - Group J',                 '2026-06-16 12:00:00'),
(56, 56, 'Austria vs Jordan - Group J',                    '2026-06-16 12:00:00'),
(57, 57, 'Argentina vs Austria - Group J',                 '2026-06-21 12:00:00'),
(58, 58, 'Jordan vs Algeria - Group J',                    '2026-06-22 12:00:00'),
(59, 59, 'Algeria vs Austria - Group J',                   '2026-06-27 12:00:00'),
(60, 60, 'Jordan vs Argentina - Group J',                  '2026-06-27 12:00:00'),
-- Group K
(61, 61, 'Portugal vs Congo DR - Group K',                 '2026-06-16 12:00:00'),
(62, 62, 'Uzbekistan vs Colombia - Group K',               '2026-06-17 12:00:00'),
(63, 63, 'Portugal vs Uzbekistan - Group K',               '2026-06-22 12:00:00'),
(64, 64, 'Colombia vs Congo DR - Group K',                 '2026-06-23 12:00:00'),
(65, 65, 'Colombia vs Portugal - Group K',                 '2026-06-26 12:00:00'),
(66, 66, 'Congo DR vs Uzbekistan - Group K',               '2026-06-26 12:00:00'),
-- Group L
(67, 67, 'England vs Croatia - Group L',                   '2026-06-16 12:00:00'),
(68, 68, 'Ghana vs Panama - Group L',                      '2026-06-16 12:00:00'),
(69, 69, 'England vs Ghana - Group L',                     '2026-06-22 12:00:00'),
(70, 70, 'Panama vs Croatia - Group L',                    '2026-06-22 12:00:00'),
(71, 71, 'Croatia vs Ghana - Group L',                     '2026-06-26 12:00:00'),
(72, 72, 'Panama vs England - Group L',                    '2026-06-26 12:00:00'),
-- Round of 32
(73, 73, 'South Africa vs Canada - Round of 32',           '2026-06-28 12:00:00'),
(74, 74, 'Germany vs Paraguay - Round of 32',              '2026-06-28 12:00:00'),
(75, 75, 'Netherlands vs Morocco - Round of 32',           '2026-06-29 12:00:00'),
(76, 76, 'Brazil vs Japan - Round of 32',                  '2026-06-29 12:00:00'),
(77, 77, 'France vs Sweden - Round of 32',                 '2026-06-30 12:00:00'),
(78, 78, 'Ivory Coast vs Norway - Round of 32',            '2026-06-30 12:00:00'),
(79, 79, 'Mexico vs Ecuador - Round of 32',                '2026-06-28 12:00:00'),
(80, 80, 'England vs Congo DR - Round of 32',              '2026-06-29 12:00:00'),
(81, 81, 'USA vs Bosnia-Herzegovina - Round of 32',        '2026-06-30 12:00:00'),
(82, 82, 'Belgium vs Senegal - Round of 32',               '2026-06-30 12:00:00'),
(83, 83, 'Portugal vs Croatia - Round of 32',              '2026-06-29 12:00:00'),
(84, 84, 'Spain vs Austria - Round of 32',                 '2026-07-01 12:00:00'),
(85, 85, 'Switzerland vs Algeria - Round of 32',           '2026-07-01 12:00:00'),
(86, 86, 'Argentina vs Cape Verde - Round of 32',          '2026-07-01 12:00:00'),
(87, 87, 'Colombia vs Ghana - Round of 32',                '2026-06-28 12:00:00'),
(88, 88, 'Australia vs Egypt - Round of 32',               '2026-07-01 12:00:00'),
-- Round of 16
(89, 89, 'Paraguay vs France - Round of 16',               '2026-07-03 12:00:00'),
(90, 90, 'Canada vs Morocco - Round of 16',                '2026-07-03 12:00:00'),
(91, 91, 'Brazil vs Norway - Round of 16',                 '2026-07-04 12:00:00'),
(92, 92, 'Mexico vs England - Round of 16',                '2026-07-04 12:00:00'),
(93, 93, 'Portugal vs Spain - Round of 16',                '2026-07-05 12:00:00'),
(94, 94, 'USA vs Belgium - Round of 16',                   '2026-07-05 12:00:00'),
(95, 95, 'Argentina vs Egypt - Round of 16',               '2026-07-02 12:00:00'),
(96, 96, 'Switzerland vs Colombia - Round of 16',          '2026-07-02 12:00:00'),
-- Quarterfinals
(97, 97, 'France vs Morocco - Quarterfinal',               '2026-07-07 12:00:00'),
(98, 98, 'Spain vs Belgium - Quarterfinal',                '2026-07-07 12:00:00'),
(99, 99, 'Norway vs England - Quarterfinal',               '2026-07-08 12:00:00'),
(100,100,'Argentina vs Switzerland - Quarterfinal',        '2026-07-08 12:00:00'),
-- Semifinals
(101,101,'France vs Spain - Semifinal',                    '2026-07-11 12:00:00'),
(102,102,'England vs Argentina - Semifinal',               '2026-07-12 12:00:00'),
-- Third place
(103,103,'France vs England - Third Place',                '2026-07-17 12:00:00'),
-- Final
(104,104,'Spain vs Argentina - Final',                     '2026-07-18 12:00:00');
-- Players and Coaches data for 2026 FIFA World Cup
-- Auto-generated from ESPN squad data

INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Raúl Rangel', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Jorge Sánchez', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'César Montes', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Edson Álvarez', 'Midfielder', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Johan Vásquez', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Érik Lira', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Luis Romo', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Álvaro Fidalgo', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Raúl Jiménez', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Alexis Vega', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Santiago Gimenez', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Carlos Acevedo', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Guillermo Ochoa', 'Goalkeeper', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Armando González', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Israel Reyes', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Julián Quiñones', 'Forward', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Orbelín Pineda', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Obed Vargas', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Gilberto Mora', 'Midfielder', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Mateo Chávez', 'Defender', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'César Huerta', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Guillermo Martínez', 'Forward', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Jesús Gallardo', 'Defender', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Luis Chávez', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Roberto Alvarado', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (1, 'Brian Gutiérrez', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Ronwen Williams', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Thabang Matuludi', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Khulumani Ndamane', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Teboho Mokoena', 'Midfielder', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Thalente Mbatha', 'Midfielder', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Aubrey Modiba', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Oswin Appollis', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Tshepang Moremi', 'Forward', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Lyle Foster', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Relebohile Mofokeng', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Themba Zwane', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Thapelo Maseko', 'Forward', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Sphephelo Sithole', 'Midfielder', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Mbekezeli Mbokazi', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Iqraam Rayners', 'Forward', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Sipho Chaine', 'Goalkeeper', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Evidence Makgopa', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Samukele Kabini', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Nkosinathi Sibisi', 'Defender', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Khuliso Mudau', 'Defender', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Ime Okon', 'Defender', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Ricardo Goss', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Jayden Adams', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Olwethu Makhanya', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Kamogelo Sebelebele', 'Midfielder', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (2, 'Bradley Cross', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Kim Seung-Gyu', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Lee Han-Beom', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Lee Gi-Hyuk', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Kim Min-Jae', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Kim Tae-Hyeon', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Hwang In-Beom', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Son Heung-Min', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Paik Seung-Ho', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Cho Gue-Sung', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Lee Jae-Sung', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Hwang Hee-Chan', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Song Bum-Keun', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Lee Tae-Seok', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Cho Wi-Je', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Kim Moon-Hwan', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Park Jin-Seop', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Bae Jun-Ho', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Oh Hyeon-Gyu', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Lee Kang-In', 'Midfielder', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Yang Hyun-Jun', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Jo Hyeon-Woo', 'Goalkeeper', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Seol Young-Woo', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Jens Castrop', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Kim Jin-Gyu', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Eom Ji-Sung', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (3, 'Lee Dong-Gyeong', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Matej Kovár', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'David Zima', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Tomás Holes', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Robin Hranác', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Vladimír Coufal', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Stepán Chaloupek', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Ladislav Krejcí', 'Defender', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Vladimír Darida', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Adam Hlozek', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Patrik Schick', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Jan Kuchta', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Lukás Cerv', 'Midfielder', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Mojmír Chytil', 'Forward', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'David Jurásek', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Pavel Sulc', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Jindrich Stanek', 'Goalkeeper', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Lukás Provod', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Michal Sadílek', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Tomás Chorý', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Jaroslav Zelený', 'Defender', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'David Doudera', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Tomás Soucek', 'Midfielder', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Lukás Hornícek', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Alexandr Sojka', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Hugo Sochurek', 'Midfielder', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (4, 'Denis Visinský', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Gregor Kobel', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Miro Muheim', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Silvan Widmer', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Nico Elvedi', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Manuel Akanji', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Denis Zakaria', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Breel Embolo', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Remo Freuler', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Johan Manzambi', 'Midfielder', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Granit Xhaka', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Dan Ndoye', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Yvon Mvogo', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Ricardo Rodríguez', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Ardon Jashari', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Djibril Sow', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Christian Fassnacht', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Rubén Vargas', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Eray Cömert', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Noah Okafor', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Michel Aebischer', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Marvin Keller', 'Goalkeeper', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Fabian Rieder', 'Midfielder', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Zeki Amdouni', 'Forward', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Aurèle Amenda', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Luca Jaquez', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (5, 'Cedric Itten', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Dayne St. Clair', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Alistair Johnston', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Alfie Jones', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Luc de Fougerolles', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Joel Waterman', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Mathieu Choinière', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Stephen Eustáquio', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Ismaël Koné', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Cyle Larin', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Jonathan David', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Liam Millar', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Tani Oluwaseyi', 'Forward', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Derek Cornelius', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Jacob Shaffelburg', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Moïse Bombito', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Maxime Crépeau', 'Goalkeeper', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Tajon Buchanan', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Owen Goodman', 'Goalkeeper', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Alphonso Davies', 'Defender', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Ali Ahmed', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Jonathan Osorio', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Richie Laryea', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Niko Sigur', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Promise David', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Nathan Saliba', 'Midfielder', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (6, 'Jayden Nelson', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Nikola Vasilj', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Nihad Mujakic', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Dennis Hadzikadunic', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Tarik Muharemovic', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Sead Kolasinac', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Benjamin Tahirovic', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Amar Dedic', 'Defender', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Armin Gigovic', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Samed Bazdar', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Ermedin Demirovic', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Edin Dzeko', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Mladen Jurkas', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Ivan Basic', 'Midfielder', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Ivan Sunjic', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Amar Memic', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Amir Hadziahmetovic', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Dzenis Burnic', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Nikola Katic', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Kerim Alajbegovic', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Esmir Bajraktarevic', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Stjepan Radeljic', 'Defender', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Martin Zlomislic', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Haris Tabakovic', 'Forward', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Nidal Celik', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Jovo Lukic', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (7, 'Ermin Mahmic', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Mahmoud Abunada', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Pedro Miguel', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Lucas Mendes', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Issa Laye', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Jassem Gaber', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Abdulaziz Hatem', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Ahmed Alaaeldin', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Edmílson Junior', 'Forward', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Mohammed Muntari', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Hassan Al-Haydos', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Akram Afif', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Karim Boudiaf', 'Midfielder', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Ayoub Al-Oui', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Homam Ahmed', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Yusuf Abdurisag', 'Forward', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Boualem Khoukhi', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Ahmed Al-Ganehi', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Sultan Al-Brake', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Almoez Ali', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Ahmed Fathy', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Salah Zakaria', 'Goalkeeper', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Meshaal Barsham', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Assim Madibo', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Tahsin Jamshid', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Al-Hashmi Al-Hussain', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (8, 'Mohamed Manai', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Alisson Becker', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Éderson', 'Midfielder', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Gabriel Magalhães', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Marquinhos', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Casemiro', 'Midfielder', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Alex Sandro', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Vinícius Júnior', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Bruno Guimarães', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Matheus Cunha', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Neymar', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Raphinha', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Weverton', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Danilo', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Bremer', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Léo Pereira', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Douglas Santos', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Fabinho', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Danilo Santos', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Endrick', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Lucas Paquetá', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Luiz Henrique', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Gabriel Martinelli', 'Forward', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Ederson', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Roger Ibañez', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Igor Thiago', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (9, 'Rayan', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Yassine Bounou', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Achraf Hakimi', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Noussair Mazraoui', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Sofyan Amrabat', 'Midfielder', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Nayef Aguerd', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Ayyoub Bouaddi', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Chemsdine Talbi', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Azzedine Ounahi', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Soufiane Rahimi', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Brahim Díaz', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Ismael Saibari', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Munir El Kajoui', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Zakaria El Ouahdi', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Issa Diop', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Samir El Mourabet', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Gessime Yassine', 'Forward', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Abde Ezzalzouli', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Chadi Riad', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Youssef Belammari', 'Defender', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Ayoub El Kaabi', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Ayoube Amaimouni', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Ahmed Reda Tagnaouti', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Bilal El Khannouss', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Neil El Aynaoui', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Redouane Halhal', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (10, 'Anass Salah-Eddine', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Angus Gunn', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Aaron Hickey', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Andy Robertson', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Scott McTominay', 'Midfielder', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Grant Hanley', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Kieran Tierney', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'John McGinn', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Tyler Fletcher', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Lyndon Dykes', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Ché Adams', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Ryan Christie', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Liam Kelly', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Jack Hendry', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Ross Stewart', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'John Souttar', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Dominic Hyam', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Ben Gannon-Doak', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'George Hirst', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Lewis Ferguson', 'Midfielder', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Lawrence Shankland', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Craig Gordon', 'Goalkeeper', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Nathan Patterson', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Kenny McLean', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Anthony Ralston', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Findlay Curtis', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (11, 'Scott McKenna', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Johny Placide', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Carlens Arcus', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Keeto Thermoncy', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Ricardo Adé', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Hannes Delcroix', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Carl Sainté', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Derrick Etienne Jr.', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Martin Expérience', 'Defender', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Duckens Nazon', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Jean-Ricner Bellegarde', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Louicius Deedson', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Alexandre Pierre', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Markhus Lacroix', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Garven Metusala', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Ruben Providence', 'Forward', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Lenny Joseph', 'Forward', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Danley Jean Jacques', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Wilson Isidor', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Yassin Fortuné', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Frantzdy Pierrot', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Josué Casimir', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Jean-Kévin Duverne', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Josué Duverger', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Wilguens Paugain', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Dominique Simon', 'Midfielder', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (12, 'Woodensky Pierre', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Matt Turner', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Sergiño Dest', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Chris Richards', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Tyler Adams', 'Midfielder', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Antonee Robinson', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Auston Trusty', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Giovanni Reyna', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Weston McKennie', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Ricardo Pepi', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Christian Pulisic', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Brenden Aaronson', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Miles Robinson', 'Defender', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Tim Ream', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Sebastian Berhalter', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Cristian Roldan', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Alex Freeman', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Malik Tillman', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Max Arfsten', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Haji Wright', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Folarin Balogun', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Timothy Weah', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Mark McKenzie', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Joe Scally', 'Defender', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Matt Freese', 'Goalkeeper', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Chris Brady', 'Goalkeeper', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (13, 'Alejandro Zendejas', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Mathew Ryan', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Milos Degenek', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Alessandro Circati', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Jacob Italiano', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Jordan Bos', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Jason Geria', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Mathew Leckie', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Connor Metcalfe', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Mohamed Toure', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Ajdin Hrustic', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Awer Mabil', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Paul Izzo', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Aiden O''Neill', 'Midfielder', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Cameron Devlin', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Kai Trewin', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Aziz Behich', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Nestory Irankunda', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Patrick Beach', 'Goalkeeper', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Harry Souttar', 'Defender', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Cristian Volpato', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Cameron Burgess', 'Defender', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Jackson Irvine', 'Midfielder', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Nishan Velupillay', 'Forward', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Paul Okon-Engstler', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Lucas Herrington', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (14, 'Tete Yengi', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Gatito Fernández', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Gustavo Velázquez', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Omar Alderete', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Juan Jose Cáceres', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Fabián Balbuena', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Júnior Alonso', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Ramón Sosa', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Diego Gómez', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Antonio Sanabria', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Miguel Almirón', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Maurício', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Orlando Gill', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'José Canale', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Andrés Cubas', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Gustavo Gómez', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Damián Bobadilla', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Alejandro Romero Gamarra', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Alex Arce', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Julio Enciso', 'Midfielder', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Braian Ojeda', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Gabriel Ávalos', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Gastón Olveira', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Matías Galarza', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Gustavo Caballero', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Isidro Pitta', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (15, 'Alexandro Maidana', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Mert Günok', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Zeki Çelik', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Merih Demiral', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Çaglar Söyüncü', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Salih Özcan', 'Midfielder', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Orkun Kökçü', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Kerem Aktürkoglu', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Arda Güler', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Deniz Gül', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Hakan Çalhanoglu', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Kenan Yildiz', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Altay Bayindir', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Eren Elmali', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Abdülkerim Bardakçi', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Ozan Kabak', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Ismail Yüksek', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Irfan Can Kahveci', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Mert Müldür', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Yunus Akgün', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Ferdi Kadioglu', 'Defender', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Baris Alper Yilmaz', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Kaan Ayhan', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Ugurcan Çakir', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Oguz Aydin', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Samet Akaydin', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (16, 'Can Uzun', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Manuel Neuer', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Antonio Rüdiger', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Waldemar Anton', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Jonathan Tah', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Aleksandar Pavlovic', 'Midfielder', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Joshua Kimmich', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Kai Havertz', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Leon Goretzka', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Jamie Leweling', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Jamal Musiala', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Nick Woltemade', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Oliver Baumann', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Pascal Gross', 'Midfielder', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Maximilian Beier', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Nico Schlotterbeck', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Angelo Stiller', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Florian Wirtz', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Nathaniel Brown', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Leroy Sané', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Nadiem Amiri', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Alexander Nübel', 'Goalkeeper', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'David Raum', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Felix Nmecha', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Malick Thiaw', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Assan Ouédraogo', 'Midfielder', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (17, 'Deniz Undav', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Yahia Fofana', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Ousmane Diomande', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Ghislain Konan', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Jean Michaël Seri', 'Midfielder', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Wilfried Singo', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Seko Fofana', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Odilon Kossounou', 'Defender', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Franck Kessié', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Ange-Yoan Bonny', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Simon Adingra', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Yan Diomande', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Elye Wahi', 'Forward', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Christopher Operi', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Oumar Diakité', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Amad Diallo', 'Forward', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Mohamed Koné', 'Goalkeeper', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Guela Doué', 'Defender', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Ibrahim Sangaré', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Nicolas Pépé', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Emmanuel Agbadou', 'Defender', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Evan Ndicka', 'Defender', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Evann Guessand', 'Forward', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Alban Lafont', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Bazoumana Touré', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Parfait Guiagon', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (18, 'Christ Inao Oulaï', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Hernán Galíndez', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Félix Torres', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Piero Hincapié', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Joel Ordóñez', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Jordy Alcívar', 'Midfielder', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Willian Pacho', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Pervis Estupiñán', 'Defender', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Anthony Valencia', 'Forward', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'John Yeboah', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Kendry Páez', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Kevin Rodríguez', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Moisés Ramírez', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Enner Valencia', 'Forward', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Alan Minda', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Pedro Vite', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Jordy Caicedo', 'Forward', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Ángelo Preciado', 'Defender', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Denil Castillo', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Gonzalo Plata', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Nilson Angulo', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Alan Franco', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Gonzalo Valle', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Moisés Caicedo', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Jeremy Arévalo', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Jackson Porozo', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (19, 'Yaimar Medina', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Eloy Room', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Shurandy Sambo', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Juriën Gaari', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Roshon van Eijma', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Sherel Floranus', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Godfried Roemeratoe', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Juninho Bacuna', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Livano Comenencia', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Jürgen Locadia', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Leandro Bacuna', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Jeremy Antonisse', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Sontje Hansen', 'Forward', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Tyrese Noslin', 'Midfielder', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Kenji Gorré', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Ar''jany Martha', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Jearl Margaritha', 'Forward', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Brandley Kuwas', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Armando Obispo', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Gervane Kastaneer', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Joshua Brenet', 'Defender', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Tahith Chong', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Kevin Felida', 'Midfielder', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Riechedly Bazoer', 'Defender', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Deveron Fonville', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Tyrick Bodak', 'Goalkeeper', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (20, 'Trevor Doornbusch', 'Goalkeeper', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Bart Verbruggen', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Lutsharel Geertruida', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Marten de Roon', 'Midfielder', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Virgil van Dijk', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Nathan Aké', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Jan Paul van Hecke', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Justin Kluivert', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Ryan Gravenberch', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Wout Weghorst', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Memphis Depay', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Cody Gakpo', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Mats Wieffer', 'Midfielder', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Robin Roefs', 'Goalkeeper', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Tijjani Reijnders', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Micky van de Ven', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Guus Til', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Noa Lang', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Donyell Malen', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Brian Brobbey', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Teun Koopmeiners', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Frenkie de Jong', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Denzel Dumfries', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Mark Flekken', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Crysencio Summerville', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Jorrel Hato', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (21, 'Quinten Timber', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Zion Suzuki', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Yukinari Sugawara', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Shogo Taniguchi', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Kou Itakura', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Yuto Nagatomo', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Wataru Endo', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Ao Tanaka', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Takefusa Kubo', 'Forward', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Keisuke Goto', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Ritsu Doan', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Daizen Maeda', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Keisuke Osako', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Keito Nakamura', 'Forward', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Junya Ito', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Daichi Kamada', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Tsuyoshi Watanabe', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Yuito Suzuki', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Ayase Ueda', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Koki Ogawa', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Ayumu Seko', 'Defender', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Hiroki Ito', 'Defender', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Takehiro Tomiyasu', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Tomoki Hayakawa', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Kaishu Sano', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Junnosuke Suzuki', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (22, 'Kento Shiogai', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Jacob Widell Zetterström', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Gustaf Lagerbielke', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Victor Lindelöf', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Isak Hien', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Gabriel Gudmundsson', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Herman Johansson', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Lucas Bergvall', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Daniel Svensson', 'Defender', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Alexander Isak', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Benjamin Nygren', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Anthony Elanga', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Viktor Johansson', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Ken Sema', 'Midfielder', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Hjalmar Ekdal', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Carl Starfelt', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Jesper Karlström', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Viktor Gyökeres', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Yasin Ayari', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Mattias Svanberg', 'Midfielder', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Eric Smith', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Alexander Bernhardsson', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Besfort Zeneli', 'Midfielder', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Kristoffer Nordfeldt', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Elliot Stroud', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Gustaf Nilsson', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (23, 'Taha Ali', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P1', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P2', 'Goalkeeper', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P3', 'Goalkeeper', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P4', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P5', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P6', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P7', 'Defender', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P8', 'Defender', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P9', 'Defender', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P10', 'Defender', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P11', 'Defender', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P12', 'Midfielder', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P13', 'Midfielder', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P14', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P15', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P16', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P17', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P18', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P19', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P20', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P21', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P22', 'Forward', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P23', 'Forward', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P24', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P25', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (24, 'Tunisia P26', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Thibaut Courtois', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Zeno Debast', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Arthur Theate', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Brandon Mechele', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Maxim De Cuyper', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Axel Witsel', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Kevin De Bruyne', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Youri Tielemans', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Romelu Lukaku', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Leandro Trossard', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Jérémy Doku', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Senne Lammens', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Mike Penders', 'Goalkeeper', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Dodi Lukébakio', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Thomas Meunier', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Koni De Winter', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Charles De Ketelaere', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Joaquin Seys', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Diego Moreira', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Hans Vanaken', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Timothy Castagne', 'Defender', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Alexis Saelemaekers', 'Forward', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Nicolas Raskin', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Amadou Onana', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Nathan Ngoy', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (25, 'Matias Fernandez-Pardo', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Mohamed El Shenawy', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Yasser Ibrahim', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Mohamed Hany', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Hossam Abdelmaguid', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Ramy Rabia', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Mohamed Abdelmoneim', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Trézéguet', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Emam Ashour', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Hamza Abdelkarim', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Mohamed Salah', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Mostafa Zico', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Haissem Hassan', 'Forward', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Ahmed Fatouh', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Hamdy Fathy', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Karim Hafez', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Mahdy Soliman', 'Goalkeeper', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Mohanad Lashin', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Nabil Donga', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Marawan Attia', 'Midfielder', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Ibrahim Adel', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Mahmoud Saber', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Omar Marmoush', 'Forward', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Mostafa Shoubir', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Tarek Alaa', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Zizo', 'Midfielder', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (26, 'Mohamed Alaa', 'Goalkeeper', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Alireza Beiranvand', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Saleh Hardani', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Ehsan Hajsafi', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Shoja Khalilzadeh', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Milad Mohammadi', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Saeid Ezatolahi', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Alireza Jahanbakhsh', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Mohammad Mohebbi', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Mehdi Taremi', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Mehdi Ghayedi', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Ali Alipour', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Payam Niazmand', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Hossein Kanani', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Saman Ghoddos', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Roozbeh Cheshmi', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Mehdi Torabi', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Arya Yousefi', 'Defender', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Amirhossein Hosseinzadeh', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Ali Nemati', 'Defender', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Shahriyar Moghanloo', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Mohammad Ghorbani', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Hossein Hosseini', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Ramin Rezaeian', 'Defender', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Dennis Dargahi', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Danial Iri', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (27, 'Amirmohammad Razzaghinia', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Max Crocombe', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Tim Payne', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Francis de Vries', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Tyler Bindon', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Michael Boxall', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Joe Bell', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Matthew Garbett', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Marko Stamenic', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Chris Wood', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Sarpreet Singh', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Elijah Just', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Alex Paulsen', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Liberato Cacace', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Alex Rufer', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Nando Pijnaker', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Finn Surman', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Kosta Barbarouses', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Ben Waine', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Ben Old', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Callum McCowatt', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Jesse Randall', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Michael Woud', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Ryan Thomas', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Callan Elliot', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Lachlan Bayliss', 'Midfielder', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (28, 'Tommy Smith', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'David Raya', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Marc Pubill', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Alejandro Grimaldo', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Eric García', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Marcos Llorente', 'Midfielder', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Mikel Merino', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Ferran Torres', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Fabián Ruiz', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Gavi', 'Midfielder', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Dani Olmo', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Yéremy Pino', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Pedro Porro', 'Defender', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Joan García', 'Goalkeeper', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Aymeric Laporte', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Álex Baena', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Rodri', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Nico Williams', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Martín Zubimendi', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Lamine Yamal', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Pedri', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Mikel Oyarzabal', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Pau Cubarsí', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Unai Simón', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Marc Cucurella', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Víctor Muñoz', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (29, 'Borja Iglesias', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Vozinha', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Stopira', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Diney Borges', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Pico Lopes', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Logan Costa', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Kevin Pina', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Jovane Cabral', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'João Paulo', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Gilson Benchimol', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Jamiro Monteiro', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Garry Rodrigues', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Márcio Rosa', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Sidny Lopes Cabral', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Deroy Duarte', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Laros Duarte', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Yannick Semedo', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Willy Semedo', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Telmo Arcanjo', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Dailon Livramento', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Ryan Mendes', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Nuno da Costa', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Steven Moreira', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'CJ dos Santos', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Wagner Pina', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Kelvin Pires', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (30, 'Hélio Varela', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Sergio Rochet', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'José María Giménez', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Sebastián Cáceres', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Ronald Araújo', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Manuel Ugarte', 'Midfielder', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Rodrigo Bentancur', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Nicolás de la Cruz', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Federico Valverde', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Darwin Núñez', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Giorgian de Arrascaeta', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Facundo Pellistri', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Santiago Mele', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Guillermo Varela', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Agustín Canobbio', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Emiliano Martínez', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Mathías Olivera', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Matías Viña', 'Defender', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Brian Rodríguez', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Rodrigo Aguirre', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Maxi Araújo', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Federico Viñas', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Joaquín Piquerez', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Fernando Muslera', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Santiago Bueno', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Juan Manuel Sanabria', 'Midfielder', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (31, 'Rodrigo Zalazar', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Nawaf Al-Aqidi', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Ali Majrashi', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Ali Lajami', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Abdulelah Al-Amri', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Hassan Al-Tambakti', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Nasser Al-Dawsari', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Musab Al-Juwayr', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Aiman Yahya', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Feras Al-Brikan', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Salem Al-Dawsari', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Saleh Al-Shehri', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Saud Abdulhamid', 'Defender', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Nawaf Boushal', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Hassan Kadish', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Abdullah Al-Khaibari', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Ziyad Al-Johani', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Khalid Al-Ghannam', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Ala Al-Hajji', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Abdullah Al-Hamdan', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Sultan Mandash', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Mohammed Al-Owais', 'Goalkeeper', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Ahmed Al-Kassar', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Mohamed Kanno', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Moteb Al-Harbi', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Jehad Thakri', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (32, 'Mohammed Abu Al-Shamat', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Brice Samba', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Malo Gusto', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Lucas Digne', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Dayot Upamecano', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Jules Koundé', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Manu Koné', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Ousmane Dembélé', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Aurélien Tchouaméni', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Marcus Thuram', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Kylian Mbappé', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Michael Olise', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Bradley Barcola', 'Forward', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'N''Golo Kanté', 'Midfielder', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Adrien Rabiot', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Ibrahima Konaté', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Mike Maignan', 'Goalkeeper', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'William Saliba', 'Defender', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Warren Zaïre-Emery', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Theo Hernández', 'Defender', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Désiré Doué', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Lucas Hernández', 'Defender', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Jean-Philippe Mateta', 'Forward', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Robin Risser', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Rayan Cherki', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Maghnes Akliouche', 'Midfielder', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (33, 'Maxence Lacroix', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Ørjan Nyland', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Morten Thorsby', 'Midfielder', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Kristoffer Ajer', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Leo Østigard', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'David Møller Wolfe', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Patrick Berg', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Alexander Sørloth', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Sander Berge', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Erling Haaland', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Martin Ødegaard', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Jørgen Strand Larsen', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Sander Tangvik', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Egil Selvik', 'Goalkeeper', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Fredrik Aursnes', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Fredrik André Bjørkan', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Marcus Holmgren Pedersen', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Torbjørn Heggem', 'Defender', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Kristian Thorstvedt', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Thelo Aasgaard', 'Midfielder', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Antonio Nusa', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Andreas Schjelderup', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Oscar Bobb', 'Midfielder', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Jens Petter Hauge', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Sondre Langas', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Henrik Falchener', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (34, 'Julian Ryerson', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Yehvann Diouf', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Mamadou Sarr', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Kalidou Koulibaly', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Abdoulaye Seck', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Idrissa Gueye', 'Midfielder', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Pathé Ciss', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Assane Diao', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Lamine Camara', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Bamba Dieng', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Sadio Mané', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Nicolas Jackson', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Cherif Ndiaye', 'Forward', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Iliman Ndiaye', 'Forward', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Ismail Jakobs', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Krépin Diatta', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Édouard Mendy', 'Goalkeeper', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Pape Matar Sarr', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Ismaïla Sarr', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Moussa Niakhaté', 'Defender', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Ibrahim Mbaye', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Habib Diarra', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Bara Sapoko Ndiaye', 'Midfielder', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Mory Diaw', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Antoine Mendy', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'El Hadji Malick Diouf', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (35, 'Pape Gueye', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Fahad Talib', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Rebin Sulaka', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Hussein Ali', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Zaid Tahseen', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Akam Hashim', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Munaf Younus', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Youssef Amyn', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Ibrahim Bayesh', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Ali Al-Hamadi', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Mohanad Ali', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Ahmed Qasim', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Jalal Hassan', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Hashim Ali', 'Forward', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Zidane Iqbal', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Ahmed Maknazi', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Amir Al-Ammari', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Ali Jasim', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Aymen Hussein', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Kevin Yakob', 'Midfielder', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Aimar Sher', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Marko Farji', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Ahmed Basil', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Merchas Doski', 'Defender', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Zaid Ismael', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Mustafa Saadoon', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (36, 'Frans Putros', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Juan Musso', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Marcos Senesi', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Nicolás Tagliafico', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Gonzalo Montiel', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Leandro Paredes', 'Midfielder', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Lisandro Martínez', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Rodrigo De Paul', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Valentín Barco', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Julián Álvarez', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Lionel Messi', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Giovani Lo Celso', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Gerónimo Rulli', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Cristian Romero', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Exequiel Palacios', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Nico González', 'Forward', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Thiago Almada', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Giuliano Simeone', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Nico Paz', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Nicolás Otamendi', 'Defender', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Alexis Mac Allister', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'José Manuel López', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Lautaro Martínez', 'Forward', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Emiliano Martínez', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Enzo Fernández', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Facundo Medina', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (37, 'Nahuel Molina', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Alexander Schlager', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'David Affengruber', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Kevin Danso', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Xaver Schlager', 'Midfielder', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Stefan Posch', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Nicolas Seiwald', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Marko Arnautovic', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'David Alaba', 'Defender', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Marcel Sabitzer', 'Midfielder', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Florian Grillitsch', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Michael Gregoritsch', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Florian Wiegele', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Patrick Pentz', 'Goalkeeper', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Sasa Kalajdzic', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Philipp Lienhart', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Phillipp Mwene', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Carney Chukwuemeka', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Romano Schmid', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Konrad Laimer', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Patrick Wimmer', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Alexander Prass', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Marco Friedl', 'Defender', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Paul Wanner', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Michael Svoboda', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (38, 'Alessandro Schöpf', 'Midfielder', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Melvin Mastil', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Aïssa Mandi', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Achraf Abada', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Mohamed Amine Tougai', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Zineddine Belaïd', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Ramiz Zerrouki', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Riyad Mahrez', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Houssem Aouar', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Amine Gouiri', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Farès Chaïbi', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Anis Hadj Moussa', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Nadhir Benbouali', 'Forward', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Jaouen Hadjam', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Hicham Boudaoui', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Rayan Aït-Nouri', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Oussama Benbot', 'Goalkeeper', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Rafik Belghali', 'Defender', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Mohamed Amoura', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Nabil Bentaleb', 'Midfielder', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Adil Boulbina', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Ramy Bensebaini', 'Defender', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Ibrahim Maza', 'Midfielder', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Luca Zidane', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Yassine Titraoui', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Farès Ghedjemis', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (39, 'Samir Chergui', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Yazeed Abulaila', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Mohammad Abu Hasheesh', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Abdallah Nasib', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Husam Abu Dahab', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Yazan Al-Arab', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Amer Jamous', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Mohammed Abu Zraiq', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Noor Al-Rawabdeh', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Ali Olwan', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Mousa Al-Tamari', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Odeh Fakhoury', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Nour Bani Ateyah', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Mahmoud Al-Mardi', 'Forward', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Rajaei Ayed', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Ibrahim Sadeh', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Mohammad Abualnadi', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Saleem Obaid', 'Defender', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Mohammad Abughoush', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Saed Al-Rosan', 'Defender', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Mohannad Abu Taha', 'Defender', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Nizar Al-Rashdan', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Abdallah Al-Fakhouri', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Ehsan Haddad', 'Defender', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Ali Azaizeh', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Mohammad Al-Daoud', 'Midfielder', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (40, 'Anas Badawi', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'David Ospina', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Daniel Muñoz', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Jhon Lucumí', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Santiago Arias', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Kevin Castaño', 'Midfielder', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Richard Ríos', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Luis Díaz', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Jorge Carrascal', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Jhon Córdoba', 'Midfielder', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'James Rodríguez', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Jhon Arias', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Camilo Vargas', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Yerry Mina', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Gustavo Puerta', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Juan Portilla', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Jefferson Lerma', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Johan Mojica', 'Defender', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Willer Ditta', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Cucho Hernández', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Juan Fernando Quintero', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Jáminton Campaz', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Deiver Machado', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Davinson Sánchez', 'Defender', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Álvaro Montero', 'Goalkeeper', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Luis Suárez', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (41, 'Andrés Gómez', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Diogo Costa', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Nélson Semedo', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Rúben Dias', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Tomás Araújo', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Diogo Dalot', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Matheus Nunes', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Cristiano Ronaldo', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Bruno Fernandes', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Gonçalo Ramos', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Bernardo Silva', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'João Félix', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'José Sá', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Renato Veiga', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Gonçalo Inácio', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'João Neves', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Francisco Trincão', 'Forward', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Rafael Leão', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Pedro Neto', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Gonçalo Guedes', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'João Cancelo', 'Defender', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Rúben Neves', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Rui Silva', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Vitinha', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Samú Costa', 'Midfielder', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Nuno Mendes', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (42, 'Francisco Conceição', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Lionel Mpasi', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Aaron Wan-Bissaka', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Steve Kapuadi', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Axel Tuanzebe', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Dylan Batubinsika', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Ngal''ayel Mukau', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Nathanaël Mbuku', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Samuel Moutoussamy', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Brian Cipenga', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Théo Bongonda', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Gaël Kakuta', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Joris Kayembe', 'Defender', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Meschack Elia', 'Forward', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Noah Sadiki', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Aaron Tshibola', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Timothy Fayulu', 'Goalkeeper', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Cédric Bakambu', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Charles Pickel', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Fiston Mayele', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Yoane Wissa', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Matthieu Epolo', 'Goalkeeper', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Chancel Mbemba', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Simon Banza', 'Forward', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Gédéon Kalulu', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Edo Kayembe', 'Midfielder', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (43, 'Arthur Masuaku', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Utkir Yusupov', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Abdukodir Khusanov', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Khojiakbar Alijonov', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Farrukh Sayfiev', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Rustam Ashurmatov', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Akmal Mozgovoy', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Otabek Shukurov', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Jamshid Iskanderov', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Odiljon Xamrobekov', 'Midfielder', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Jaloliddin Masharipov', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Oston Urunov', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Abduvohid Nematov', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Sherzod Nasrullaev', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Eldor Shomurodov', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Umar Eshmurodov', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Botirali Ergashev', 'Goalkeeper', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Dostonbek Khamdamov', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Abdulla Abdullaev', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Azizjon Ganiev', 'Midfielder', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Azizbek Amonov', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Igor Sergeev', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Abbosbek Fayzullaev', 'Midfielder', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Sherzod Esanov', 'Midfielder', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Behruzjon Karimov', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Avazbek Ulmasaliyev', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (44, 'Jakhongir Urozov', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Jordan Pickford', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Ezri Konsa', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Nico O''Reilly', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Declan Rice', 'Midfielder', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'John Stones', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Marc Guéhi', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Bukayo Saka', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Elliot Anderson', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Harry Kane', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Jude Bellingham', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Marcus Rashford', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Trevoh Chalobah', 'Defender', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Dean Henderson', 'Goalkeeper', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Jordan Henderson', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Dan Burn', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Kobbie Mainoo', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Morgan Rogers', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Anthony Gordon', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Ollie Watkins', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Noni Madueke', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Eberechi Eze', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Ivan Toney', 'Forward', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'James Trafford', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Reece James', 'Defender', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Djed Spence', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (45, 'Jarell Quansah', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Dominik Livakovic', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Josip Stanisic', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Marin Pongracic', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Josko Gvardiol', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Duje Caleta-Car', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Josip Sutalo', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Nikola Moro', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Mateo Kovacic', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Andrej Kramaric', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Luka Modric', 'Midfielder', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Ante Budimir', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Ivor Pandur', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Nikola Vlasic', 'Midfielder', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Ivan Perisic', 'Forward', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Mario Pasalic', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Martin Baturina', 'Midfielder', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Petar Sucic', 'Midfielder', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Kristijan Jakic', 'Midfielder', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Toni Fruk', 'Midfielder', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Igor Matanovic', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Luka Sucic', 'Midfielder', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Luka Vuskovic', 'Defender', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Dominik Kotarski', 'Goalkeeper', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Marco Pasalic', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Martin Erlic', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (46, 'Petar Musa', 'Forward', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Lawrence Ati Zigi', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Alidu Seidu', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Caleb Yirenkyi', 'Midfielder', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Jonas Adjetey', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Thomas Partey', 'Midfielder', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Abdul Mumin', 'Defender', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Fatawu Issahaku', 'Forward', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Kwasi Sibo', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Jordan Ayew', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Brandon Thomas-Asante', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Antoine Semenyo', 'Forward', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Joseph Anang', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Christopher Bonsu Baah', 'Forward', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Gideon Mensah', 'Defender', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Elisha Owusu', 'Midfielder', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Benjamin Asare', 'Goalkeeper', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Baba Rahman', 'Defender', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Jerome Opoku', 'Defender', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Iñaki Williams', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Augustine Boakye', 'Forward', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Kojo Peprah Oppong', 'Defender', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Kamaldeen Sulemana', 'Forward', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Derrick Luckassen', 'Defender', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Ernest Nuamah', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Prince Adu', 'Forward', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (47, 'Marvin Senaya', 'Defender', 26);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Luis Mejía', 'Goalkeeper', 1);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'César Blackman', 'Defender', 2);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'José Córdoba', 'Defender', 3);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Fidel Escobar', 'Defender', 4);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Edgardo Fariña', 'Defender', 5);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Cristian Martínez', 'Midfielder', 6);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'José Luis Rodríguez', 'Midfielder', 7);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Adalberto Carrasquilla', 'Midfielder', 8);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Tomás Rodríguez', 'Forward', 9);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Ismael Díaz', 'Forward', 10);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Édgar Yoel Bárcenas', 'Midfielder', 11);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'César Samudio', 'Goalkeeper', 12);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Jiovany Ramos', 'Defender', 13);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Carlos Harvey', 'Midfielder', 14);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Éric Davis', 'Defender', 15);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Andrés Andrade', 'Defender', 16);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'José Fajardo', 'Forward', 17);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Cecilio Waterman', 'Forward', 18);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Alberto Quintero', 'Forward', 19);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Aníbal Godoy', 'Midfielder', 20);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'César Yanis', 'Forward', 21);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Orlando Mosquera', 'Goalkeeper', 22);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Amir Murillo', 'Defender', 23);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Azarias Londoño', 'Forward', 24);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Roderick Miller', 'Defender', 25);
INSERT INTO players (team_id, name, position, jersey_number) VALUES (48, 'Jorge Gutiérrez', 'Defender', 26);

INSERT INTO coaches (team_id, name, role) VALUES (1, 'Javier Aguirre', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (2, 'Hugo Broos', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (3, 'Hong Myung-Bo', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (4, 'Ivan Hašek', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (5, 'Murat Yakin', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (6, 'Jesse Marsch', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (7, 'Sergej Barbarez', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (8, 'Tintín Márquez', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (9, 'Dorival Júnior', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (10, 'Walid Regragui', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (11, 'Steve Clarke', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (12, 'Sébastien Migné', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (13, 'Mauricio Pochettino', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (14, 'Tony Popovic', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (15, 'Gustavo Alfaro', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (16, 'Vincenzo Montella', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (17, 'Julian Nagelsmann', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (18, 'Emerse Faé', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (19, 'Sebastián Beccacece', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (20, 'Dick Advocaat', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (21, 'Ronald Koeman', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (22, 'Hajime Moriyasu', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (23, 'Jon Dahl Tomasson', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (24, 'Faouzi Benzarti', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (25, 'Domenico Tedesco', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (26, 'Hossam Hassan', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (27, 'Amir Ghalenoei', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (28, 'Darren Bazeley', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (29, 'Luis de la Fuente', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (30, 'Bubista', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (31, 'Marcelo Bielsa', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (32, 'Roberto Mancini', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (33, 'Zinedine Zidane', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (34, 'Ståle Solbakken', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (35, 'Pape Thiaw', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (36, 'Jesús Casas', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (37, 'Lionel Scaloni', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (38, 'Ralf Rangnick', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (39, 'Vladimir Petkovic', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (40, 'Hussein Ammouta', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (41, 'Néstor Lorenzo', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (42, 'Roberto Martínez', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (43, 'Sébastien Desabre', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (44, 'Srečko Katanec', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (45, 'Thomas Tuchel', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (46, 'Zlatko Dalić', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (47, 'Otto Addo', 'Head Coach');
INSERT INTO coaches (team_id, name, role) VALUES (48, 'Thomas Christiansen', 'Head Coach');

