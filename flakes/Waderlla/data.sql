-- Kod Śniegu: input tables for this flake (SQLite).
CREATE TABLE crystal (id INTEGER PRIMARY KEY, part TEXT, type TEXT, position REAL, length REAL, angle REAL, thickness REAL, size REAL);
INSERT INTO crystal VALUES (1, 'crystal_01', 'needle', 14, 10, 65, 1, 0),
(2, 'crystal_02', 'branch', 16, 23, 44, 2, 0),
(3, 'crystal_03', 'plate', 24, 6, 45, 1.5, 4),
(4, 'crystal_04', 'branch', 31, 37, 38, 2.5, 0),
(5, 'crystal_05', 'needle', 35, 13, 33, 1, 0),
(6, 'crystal_06', 'star', 45, 38, 57, 2, 3),
(7, 'crystal_07', 'branch', 50, 49, 41, 2.5, 0),
(8, 'crystal_08', 'plate', 56, 8, 49, 1.5, 5),
(9, 'crystal_09', 'needle', 63, 17, 21, 1, 0),
(10, 'crystal_10', 'branch', 69, 42, 37, 2, 2),
(11, 'crystal_11', 'star', 72, 23, 59, 1.5, 4),
(12, 'crystal_12', 'needle', 80, 14, 33, 1, 0),
(13, 'crystal_13', 'branch', 86, 17, 53, 1.5, 2),
(14, 'crystal_14', 'plate', 90, 4, 54, 1, 3);
CREATE TABLE branches (branch_id INTEGER PRIMARY KEY, position REAL, length REAL, angle REAL);
INSERT INTO branches VALUES (1, 14, 21, 55),
(2, 24, 27, 44),
(3, 36, 27, 55),
(4, 43, 42, 36),
(5, 55, 27, 42),
(6, 65, 25, 50),
(7, 74, 19, 33),
(8, 86, 9, 52);
CREATE TABLE crystals (branch_id INTEGER, size REAL, thickness REAL);
INSERT INTO crystals VALUES (1, 3, 1.5),
(2, 5, 2),
(4, 6, 2.5),
(5, 4, 2),
(7, 5, 1.5),
(8, 2, 1);
