-- Teams: 48 teams, 16 groups (A-P), 3 teams per group
INSERT INTO teams (id, name, fifa_code, flag_url, group_name) VALUES
(1,  'Canada',              'CAN', '/flags/can.png', 'A'),
(2,  'Mexico',              'MEX', '/flags/mex.png', 'A'),
(3,  'Saudi Arabia',        'KSA', '/flags/ksa.png', 'A'),
(4,  'USA',                 'USA', '/flags/usa.png', 'B'),
(5,  'Uruguay',             'URU', '/flags/uru.png', 'B'),
(6,  'Panama',              'PAN', '/flags/pan.png', 'B'),
(7,  'Argentina',           'ARG', '/flags/arg.png', 'C'),
(8,  'Poland',              'POL', '/flags/pol.png', 'C'),
(9,  'New Zealand',         'NZL', '/flags/nzl.png', 'C'),
(10, 'Brazil',              'BRA', '/flags/bra.png', 'D'),
(11, 'Iran',                'IRN', '/flags/irn.png', 'D'),
(12, 'Jamaica',             'JAM', '/flags/jam.png', 'D'),
(13, 'France',              'FRA', '/flags/fra.png', 'E'),
(14, 'Peru',                'PER', '/flags/per.png', 'E'),
(15, 'Burkina Faso',        'BFA', '/flags/bfa.png', 'E'),
(16, 'England',             'ENG', '/flags/eng.png', 'F'),
(17, 'Senegal',             'SEN', '/flags/sen.png', 'F'),
(18, 'Bahrain',             'BHR', '/flags/bhr.png', 'F'),
(19, 'Germany',             'GER', '/flags/ger.png', 'G'),
(20, 'Ecuador',             'ECU', '/flags/ecu.png', 'G'),
(21, 'UAE',                 'UAE', '/flags/uae.png', 'G'),
(22, 'Spain',               'ESP', '/flags/esp.png', 'H'),
(23, 'Ghana',               'GHA', '/flags/gha.png', 'H'),
(24, 'Qatar',               'QAT', '/flags/qat.png', 'H'),
(25, 'Italy',               'ITA', '/flags/ita.png', 'I'),
(26, 'Nigeria',             'NGA', '/flags/nga.png', 'I'),
(27, 'Oman',                'OMA', '/flags/oma.png', 'I'),
(28, 'Portugal',            'POR', '/flags/por.png', 'J'),
(29, 'Japan',               'JPN', '/flags/jpn.png', 'J'),
(30, 'Zambia',              'ZAM', '/flags/zam.png', 'J'),
(31, 'Belgium',             'BEL', '/flags/bel.png', 'K'),
(32, 'Morocco',             'MAR', '/flags/mar.png', 'K'),
(33, 'Bolivia',             'BOL', '/flags/bol.png', 'K'),
(34, 'Netherlands',         'NED', '/flags/ned.png', 'L'),
(35, 'Denmark',             'DEN', '/flags/den.png', 'L'),
(36, 'Trinidad and Tobago', 'TRI', '/flags/tri.png', 'L'),
(37, 'Croatia',             'CRO', '/flags/cro.png', 'M'),
(38, 'Colombia',            'COL', '/flags/col.png', 'M'),
(39, 'Angola',              'ANG', '/flags/ang.png', 'M'),
(40, 'Switzerland',         'SUI', '/flags/sui.png', 'N'),
(41, 'Chile',               'CHI', '/flags/chi.png', 'N'),
(42, 'China',               'CHN', '/flags/chn.png', 'N'),
(43, 'Sweden',              'SWE', '/flags/swe.png', 'O'),
(44, 'Algeria',             'ALG', '/flags/alg.png', 'O'),
(45, 'Australia',           'AUS', '/flags/aus.png', 'O'),
(46, 'Wales',               'WAL', '/flags/wal.png', 'P'),
(47, 'Egypt',               'EGY', '/flags/egy.png', 'P'),
(48, 'Ukraine',             'UKR', '/flags/ukr.png', 'P');

-- Group stage matches (48 matches, IDs 1-48)
-- Group A
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(1,  1,  2,  'GROUP', 'A', '2026-06-11 20:00:00', 'FINISHED', 1, 2, 'AWAY'),
(2,  1,  3,  'GROUP', 'A', '2026-06-15 17:00:00', 'FINISHED', 3, 0, 'HOME'),
(3,  2,  3,  'GROUP', 'A', '2026-06-19 20:00:00', 'FINISHED', 4, 0, 'HOME');

-- Group B
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(4,  4,  5,  'GROUP', 'B', '2026-06-11 17:00:00', 'FINISHED', 1, 1, 'DRAW'),
(5,  4,  6,  'GROUP', 'B', '2026-06-16 20:00:00', 'FINISHED', 2, 0, 'HOME'),
(6,  5,  6,  'GROUP', 'B', '2026-06-20 17:00:00', 'FINISHED', 3, 0, 'HOME');

-- Group C
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(7,  7,  8,  'GROUP', 'C', '2026-06-12 20:00:00', 'FINISHED', 2, 0, 'HOME'),
(8,  7,  9,  'GROUP', 'C', '2026-06-16 17:00:00', 'FINISHED', 5, 0, 'HOME'),
(9,  8,  9,  'GROUP', 'C', '2026-06-20 20:00:00', 'FINISHED', 3, 0, 'HOME');

-- Group D
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(10, 10, 11, 'GROUP', 'D', '2026-06-12 17:00:00', 'FINISHED', 3, 0, 'HOME'),
(11, 10, 12, 'GROUP', 'D', '2026-06-17 20:00:00', 'FINISHED', 4, 0, 'HOME'),
(12, 11, 12, 'GROUP', 'D', '2026-06-21 17:00:00', 'FINISHED', 2, 0, 'HOME');

-- Group E
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(13, 13, 14, 'GROUP', 'E', '2026-06-13 20:00:00', 'FINISHED', 2, 0, 'HOME'),
(14, 13, 15, 'GROUP', 'E', '2026-06-17 17:00:00', 'FINISHED', 3, 0, 'HOME'),
(15, 14, 15, 'GROUP', 'E', '2026-06-21 20:00:00', 'FINISHED', 2, 1, 'HOME');

-- Group F
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(16, 16, 17, 'GROUP', 'F', '2026-06-13 17:00:00', 'FINISHED', 2, 0, 'HOME'),
(17, 16, 18, 'GROUP', 'F', '2026-06-18 20:00:00', 'FINISHED', 4, 0, 'HOME'),
(18, 17, 18, 'GROUP', 'F', '2026-06-22 17:00:00', 'FINISHED', 2, 0, 'HOME');

-- Group G
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(19, 19, 20, 'GROUP', 'G', '2026-06-14 20:00:00', 'FINISHED', 3, 0, 'HOME'),
(20, 19, 21, 'GROUP', 'G', '2026-06-18 17:00:00', 'FINISHED', 5, 0, 'HOME'),
(21, 20, 21, 'GROUP', 'G', '2026-06-22 20:00:00', 'FINISHED', 2, 0, 'HOME');

-- Group H
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(22, 22, 23, 'GROUP', 'H', '2026-06-14 17:00:00', 'FINISHED', 2, 1, 'HOME'),
(23, 22, 24, 'GROUP', 'H', '2026-06-19 17:00:00', 'FINISHED', 4, 0, 'HOME'),
(24, 23, 24, 'GROUP', 'H', '2026-06-23 20:00:00', 'FINISHED', 3, 0, 'HOME');

-- Group I
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(25, 25, 26, 'GROUP', 'I', '2026-06-15 20:00:00', 'FINISHED', 2, 0, 'HOME'),
(26, 25, 27, 'GROUP', 'I', '2026-06-19 20:00:00', 'FINISHED', 3, 0, 'HOME'),
(27, 26, 27, 'GROUP', 'I', '2026-06-23 17:00:00', 'FINISHED', 2, 0, 'HOME');

-- Group J
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(28, 28, 29, 'GROUP', 'J', '2026-06-12 14:00:00', 'FINISHED', 2, 1, 'HOME'),
(29, 28, 30, 'GROUP', 'J', '2026-06-20 17:00:00', 'FINISHED', 3, 0, 'HOME'),
(30, 29, 30, 'GROUP', 'J', '2026-06-24 20:00:00', 'FINISHED', 2, 0, 'HOME');

-- Group K
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(31, 31, 32, 'GROUP', 'K', '2026-06-13 14:00:00', 'FINISHED', 2, 0, 'HOME'),
(32, 31, 33, 'GROUP', 'K', '2026-06-21 17:00:00', 'FINISHED', 3, 0, 'HOME'),
(33, 32, 33, 'GROUP', 'K', '2026-06-25 20:00:00', 'FINISHED', 2, 0, 'HOME');

-- Group L
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(34, 34, 35, 'GROUP', 'L', '2026-06-14 14:00:00', 'FINISHED', 2, 1, 'HOME'),
(35, 34, 36, 'GROUP', 'L', '2026-06-22 17:00:00', 'FINISHED', 4, 0, 'HOME'),
(36, 35, 36, 'GROUP', 'L', '2026-06-26 20:00:00', 'FINISHED', 3, 0, 'HOME');

-- Group M
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(37, 37, 38, 'GROUP', 'M', '2026-06-15 14:00:00', 'FINISHED', 2, 1, 'HOME'),
(38, 37, 39, 'GROUP', 'M', '2026-06-23 17:00:00', 'FINISHED', 3, 0, 'HOME'),
(39, 38, 39, 'GROUP', 'M', '2026-06-25 17:00:00', 'FINISHED', 2, 0, 'HOME');

-- Group N
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(40, 40, 41, 'GROUP', 'N', '2026-06-16 14:00:00', 'FINISHED', 2, 1, 'HOME'),
(41, 40, 42, 'GROUP', 'N', '2026-06-24 17:00:00', 'FINISHED', 3, 0, 'HOME'),
(42, 41, 42, 'GROUP', 'N', '2026-06-26 17:00:00', 'FINISHED', 2, 0, 'HOME');

-- Group O
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(43, 44, 43, 'GROUP', 'O', '2026-06-17 14:00:00', 'FINISHED', 1, 1, 'DRAW'),
(44, 44, 45, 'GROUP', 'O', '2026-06-25 17:00:00', 'FINISHED', 2, 0, 'HOME'),
(45, 43, 45, 'GROUP', 'O', '2026-06-27 20:00:00', 'FINISHED', 2, 0, 'HOME');

-- Group P
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(46, 47, 46, 'GROUP', 'P', '2026-06-18 14:00:00', 'FINISHED', 1, 1, 'DRAW'),
(47, 47, 48, 'GROUP', 'P', '2026-06-26 17:00:00', 'FINISHED', 2, 0, 'HOME'),
(48, 46, 48, 'GROUP', 'P', '2026-06-27 17:00:00', 'FINISHED', 2, 0, 'HOME');

-- Knockout stage: Round of 32 (16 matches, IDs 49-64)
-- 1A vs 2B, 1C vs 2D, 1E vs 2F, 1G vs 2H, 1I vs 2J, 1K vs 2L, 1M vs 2N, 1O vs 2P
-- 1B vs 2A, 1D vs 2C, 1F vs 2E, 1H vs 2G, 1J vs 2I, 1L vs 2K, 1N vs 2M, 1P vs 2O
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
-- R32 Match 1: 1A(Mexico) vs 2B(USA)
(49, 2,  4,  'R32', NULL, '2026-06-28 20:00:00', 'FINISHED', 2, 0, 'HOME'),
-- R32 Match 2: 1C(Argentina) vs 2D(Iran)
(50, 7,  11, 'R32', NULL, '2026-06-28 17:00:00', 'FINISHED', 3, 0, 'HOME'),
-- R32 Match 3: 1E(France) vs 2F(Senegal)
(51, 13, 17, 'R32', NULL, '2026-06-29 20:00:00', 'FINISHED', 2, 0, 'HOME'),
-- R32 Match 4: 1G(Germany) vs 2H(Ghana)
(52, 19, 23, 'R32', NULL, '2026-06-29 17:00:00', 'FINISHED', 2, 0, 'HOME'),
-- R32 Match 5: 1I(Italy) vs 2J(Japan)
(53, 25, 29, 'R32', NULL, '2026-06-30 20:00:00', 'FINISHED', 2, 0, 'HOME'),
-- R32 Match 6: 1K(Belgium) vs 2L(Denmark)
(54, 31, 35, 'R32', NULL, '2026-06-30 17:00:00', 'FINISHED', 2, 0, 'HOME'),
-- R32 Match 7: 1M(Croatia) vs 2N(Chile)
(55, 37, 41, 'R32', NULL, '2026-07-01 20:00:00', 'FINISHED', 2, 1, 'HOME'),
-- R32 Match 8: 1O(Algeria) vs 2P(Wales)
(56, 44, 46, 'R32', NULL, '2026-07-01 17:00:00', 'FINISHED', 1, 1, 'DRAW'),
-- R32 Match 9: 1B(Uruguay) vs 2A(Canada)
(57, 5,  1,  'R32', NULL, '2026-06-29 14:00:00', 'FINISHED', 1, 0, 'HOME'),
-- R32 Match 10: 1D(Brazil) vs 2C(Poland)
(58, 10, 8,  'R32', NULL, '2026-06-30 14:00:00', 'FINISHED', 3, 0, 'HOME'),
-- R32 Match 11: 1F(England) vs 2E(Peru)
(59, 16, 14, 'R32', NULL, '2026-07-01 14:00:00', 'FINISHED', 2, 0, 'HOME'),
-- R32 Match 12: 1H(Spain) vs 2G(Ecuador)
(60, 22, 20, 'R32', NULL, '2026-06-28 14:00:00', 'FINISHED', 2, 0, 'HOME'),
-- R32 Match 13: 1J(Portugal) vs 2I(Nigeria)
(61, 28, 26, 'R32', NULL, '2026-06-29 17:00:00', 'FINISHED', 2, 0, 'HOME'),
-- R32 Match 14: 1L(Netherlands) vs 2K(Morocco)
(62, 34, 32, 'R32', NULL, '2026-06-30 20:00:00', 'FINISHED', 2, 0, 'HOME'),
-- R32 Match 15: 1N(Switzerland) vs 2M(Colombia)
(63, 40, 38, 'R32', NULL, '2026-07-01 20:00:00', 'FINISHED', 1, 2, 'AWAY'),
-- R32 Match 16: 1P(Egypt) vs 2O(Sweden)
(64, 47, 43, 'R32', NULL, '2026-06-28 17:00:00', 'FINISHED', 2, 1, 'HOME');

-- Round of 16 (8 matches, IDs 65-72)
-- W49 vs W50, W51 vs W52, W53 vs W54, W55 vs W56, W57 vs W58, W59 vs W60, W61 vs W62, W63 vs W64
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
-- W49(Mexico) vs W50(Argentina)
(65, 2,  7,  'R16', NULL, '2026-07-03 20:00:00', 'FINISHED', 1, 2, 'AWAY'),
-- W51(France) vs W52(Germany)
(66, 13, 19, 'R16', NULL, '2026-07-03 17:00:00', 'FINISHED', 2, 1, 'HOME'),
-- W53(Italy) vs W54(Belgium)
(67, 25, 31, 'R16', NULL, '2026-07-04 20:00:00', 'FINISHED', 1, 1, 'DRAW'),
-- W55(Croatia) vs W56(Algeria)
(68, 37, 44, 'R16', NULL, '2026-07-04 17:00:00', 'FINISHED', 2, 0, 'HOME'),
-- W57(Uruguay) vs W58(Brazil)
(69, 5,  10, 'R16', NULL, '2026-07-05 20:00:00', 'FINISHED', 1, 2, 'AWAY'),
-- W59(England) vs W60(Spain)
(70, 16, 22, 'R16', NULL, '2026-07-05 17:00:00', 'FINISHED', 2, 1, 'HOME'),
-- W61(Portugal) vs W62(Netherlands)
(71, 28, 34, 'R16', NULL, '2026-07-06 20:00:00', 'FINISHED', 2, 1, 'HOME'),
-- W63(Colombia) vs W64(Egypt)
(72, 38, 47, 'R16', NULL, '2026-07-06 17:00:00', 'FINISHED', 0, 1, 'AWAY');

-- Quarterfinals (4 matches, IDs 73-76)
-- W65 vs W66, W67 vs W68, W69 vs W70, W71 vs W72
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
-- W65(Argentina) vs W66(France)
(73, 7,  13, 'QF', NULL, '2026-07-08 20:00:00', 'FINISHED', 1, 0, 'HOME'),
-- W67(Italy) vs W68(Croatia)
(74, 25, 37, 'QF', NULL, '2026-07-08 17:00:00', 'FINISHED', 2, 0, 'HOME'),
-- W69(Brazil) vs W70(England)
(75, 10, 16, 'QF', NULL, '2026-07-09 20:00:00', 'FINISHED', 2, 1, 'HOME'),
-- W71(Portugal) vs W72(Egypt)
(76, 28, 47, 'QF', NULL, '2026-07-09 17:00:00', 'FINISHED', 2, 0, 'HOME');

-- Semifinals (2 matches, IDs 77-78)
-- W73 vs W74, W75 vs W76
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
-- W73(Argentina) vs W74(Italy)
(77, 7,  25, 'SF', NULL, '2026-07-12 20:00:00', 'FINISHED', 2, 1, 'HOME'),
-- W75(Brazil) vs W76(Portugal)
(78, 10, 28, 'SF', NULL, '2026-07-13 20:00:00', 'FINISHED', 1, 1, 'DRAW');

-- Third place match (ID 79)
-- L77(Italy) vs L78(Portugal)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(79, 25, 28, '3RD', NULL, '2026-07-16 20:00:00', 'FINISHED', 2, 2, 'DRAW');

-- Final (ID 80)
-- W77(Argentina) vs W78(Brazil)
INSERT INTO matches (id, home_team_id, away_team_id, stage, group_name, match_date, status, home_score, away_score, winner) VALUES
(80, 7,  10, 'FINAL', NULL, '2026-07-17 20:00:00', 'FINISHED', 1, 1, 'DRAW');

-- Discussions for each match
INSERT INTO discussions (id, match_id, title, created_at) VALUES
(1,  1,  'Canada vs Mexico - Group A',                      '2026-06-10 12:00:00'),
(2,  2,  'Canada vs Saudi Arabia - Group A',                '2026-06-14 12:00:00'),
(3,  3,  'Mexico vs Saudi Arabia - Group A',                '2026-06-18 12:00:00'),
(4,  4,  'USA vs Uruguay - Group B',                        '2026-06-10 12:00:00'),
(5,  5,  'USA vs Panama - Group B',                         '2026-06-15 12:00:00'),
(6,  6,  'Uruguay vs Panama - Group B',                     '2026-06-19 12:00:00'),
(7,  7,  'Argentina vs Poland - Group C',                   '2026-06-11 12:00:00'),
(8,  8,  'Argentina vs New Zealand - Group C',              '2026-06-15 12:00:00'),
(9,  9,  'Poland vs New Zealand - Group C',                 '2026-06-19 12:00:00'),
(10, 10, 'Brazil vs Iran - Group D',                        '2026-06-11 12:00:00'),
(11, 11, 'Brazil vs Jamaica - Group D',                     '2026-06-16 12:00:00'),
(12, 12, 'Iran vs Jamaica - Group D',                       '2026-06-20 12:00:00'),
(13, 13, 'France vs Peru - Group E',                        '2026-06-12 12:00:00'),
(14, 14, 'France vs Burkina Faso - Group E',                '2026-06-16 12:00:00'),
(15, 15, 'Peru vs Burkina Faso - Group E',                  '2026-06-20 12:00:00'),
(16, 16, 'England vs Senegal - Group F',                    '2026-06-12 12:00:00'),
(17, 17, 'England vs Bahrain - Group F',                    '2026-06-17 12:00:00'),
(18, 18, 'Senegal vs Bahrain - Group F',                    '2026-06-21 12:00:00'),
(19, 19, 'Germany vs Ecuador - Group G',                    '2026-06-13 12:00:00'),
(20, 20, 'Germany vs UAE - Group G',                        '2026-06-17 12:00:00'),
(21, 21, 'Ecuador vs UAE - Group G',                        '2026-06-21 12:00:00'),
(22, 22, 'Spain vs Ghana - Group H',                        '2026-06-13 12:00:00'),
(23, 23, 'Spain vs Qatar - Group H',                        '2026-06-18 12:00:00'),
(24, 24, 'Ghana vs Qatar - Group H',                        '2026-06-22 12:00:00'),
(25, 25, 'Italy vs Nigeria - Group I',                      '2026-06-14 12:00:00'),
(26, 26, 'Italy vs Oman - Group I',                         '2026-06-18 12:00:00'),
(27, 27, 'Nigeria vs Oman - Group I',                       '2026-06-22 12:00:00'),
(28, 28, 'Portugal vs Japan - Group J',                     '2026-06-11 12:00:00'),
(29, 29, 'Portugal vs Zambia - Group J',                    '2026-06-19 12:00:00'),
(30, 30, 'Japan vs Zambia - Group J',                       '2026-06-23 12:00:00'),
(31, 31, 'Belgium vs Morocco - Group K',                    '2026-06-12 12:00:00'),
(32, 32, 'Belgium vs Bolivia - Group K',                    '2026-06-20 12:00:00'),
(33, 33, 'Morocco vs Bolivia - Group K',                    '2026-06-24 12:00:00'),
(34, 34, 'Netherlands vs Denmark - Group L',                '2026-06-13 12:00:00'),
(35, 35, 'Netherlands vs Trinidad and Tobago - Group L',    '2026-06-21 12:00:00'),
(36, 36, 'Denmark vs Trinidad and Tobago - Group L',        '2026-06-25 12:00:00'),
(37, 37, 'Croatia vs Colombia - Group M',                   '2026-06-14 12:00:00'),
(38, 38, 'Croatia vs Angola - Group M',                     '2026-06-22 12:00:00'),
(39, 39, 'Colombia vs Angola - Group M',                    '2026-06-24 12:00:00'),
(40, 40, 'Switzerland vs Chile - Group N',                  '2026-06-15 12:00:00'),
(41, 41, 'Switzerland vs China - Group N',                  '2026-06-23 12:00:00'),
(42, 42, 'Chile vs China - Group N',                        '2026-06-25 12:00:00'),
(43, 43, 'Algeria vs Sweden - Group O',                     '2026-06-16 12:00:00'),
(44, 44, 'Algeria vs Australia - Group O',                  '2026-06-24 12:00:00'),
(45, 45, 'Sweden vs Australia - Group O',                   '2026-06-26 12:00:00'),
(46, 46, 'Egypt vs Wales - Group P',                        '2026-06-17 12:00:00'),
(47, 47, 'Egypt vs Ukraine - Group P',                      '2026-06-25 12:00:00'),
(48, 48, 'Wales vs Ukraine - Group P',                      '2026-06-26 12:00:00'),
(49, 49, 'Mexico vs USA - Round of 32',                     '2026-06-27 12:00:00'),
(50, 50, 'Argentina vs Iran - Round of 32',                 '2026-06-27 12:00:00'),
(51, 51, 'France vs Senegal - Round of 32',                 '2026-06-28 12:00:00'),
(52, 52, 'Germany vs Ghana - Round of 32',                  '2026-06-28 12:00:00'),
(53, 53, 'Italy vs Japan - Round of 32',                    '2026-06-29 12:00:00'),
(54, 54, 'Belgium vs Denmark - Round of 32',                '2026-06-29 12:00:00'),
(55, 55, 'Croatia vs Chile - Round of 32',                  '2026-06-30 12:00:00'),
(56, 56, 'Algeria vs Wales - Round of 32',                  '2026-06-30 12:00:00'),
(57, 57, 'Uruguay vs Canada - Round of 32',                 '2026-06-28 12:00:00'),
(58, 58, 'Brazil vs Poland - Round of 32',                  '2026-06-29 12:00:00'),
(59, 59, 'England vs Peru - Round of 32',                   '2026-06-30 12:00:00'),
(60, 60, 'Spain vs Ecuador - Round of 32',                  '2026-06-27 12:00:00'),
(61, 61, 'Portugal vs Nigeria - Round of 32',               '2026-06-28 12:00:00'),
(62, 62, 'Netherlands vs Morocco - Round of 32',            '2026-06-29 12:00:00'),
(63, 63, 'Switzerland vs Colombia - Round of 32',           '2026-06-30 12:00:00'),
(64, 64, 'Egypt vs Sweden - Round of 32',                   '2026-06-27 12:00:00'),
(65, 65, 'Mexico vs Argentina - Round of 16',               '2026-07-02 12:00:00'),
(66, 66, 'France vs Germany - Round of 16',                 '2026-07-02 12:00:00'),
(67, 67, 'Italy vs Belgium - Round of 16',                  '2026-07-03 12:00:00'),
(68, 68, 'Croatia vs Algeria - Round of 16',                '2026-07-03 12:00:00'),
(69, 69, 'Uruguay vs Brazil - Round of 16',                 '2026-07-04 12:00:00'),
(70, 70, 'England vs Spain - Round of 16',                  '2026-07-04 12:00:00'),
(71, 71, 'Portugal vs Netherlands - Round of 16',           '2026-07-05 12:00:00'),
(72, 72, 'Colombia vs Egypt - Round of 16',                 '2026-07-05 12:00:00'),
(73, 73, 'Argentina vs France - Quarterfinal',              '2026-07-07 12:00:00'),
(74, 74, 'Italy vs Croatia - Quarterfinal',                 '2026-07-07 12:00:00'),
(75, 75, 'Brazil vs England - Quarterfinal',                '2026-07-08 12:00:00'),
(76, 76, 'Portugal vs Egypt - Quarterfinal',                '2026-07-08 12:00:00'),
(77, 77, 'Argentina vs Italy - Semifinal',                  '2026-07-11 12:00:00'),
(78, 78, 'Brazil vs Portugal - Semifinal',                  '2026-07-12 12:00:00'),
(79, 79, 'Italy vs Portugal - Third Place',                 '2026-07-15 12:00:00'),
(80, 80, 'Argentina vs Brazil - Final',                     '2026-07-16 12:00:00');