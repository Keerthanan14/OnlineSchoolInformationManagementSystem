DROP DATABASE IF EXISTS `newOnlineSchool`;
create database newOnlineSchool;
use newOnlineSchool;

DROP TABLE IF EXISTS `staff`;
CREATE TABLE `staff` (
  `staffID` char(6) NOT NULL UNIQUE,
  `firstName` varchar(100) NOT NULL,
  `lastName` varchar(100) NOT NULL,
  `dob` date NOT NULL,
  `nic` varchar(20) NOT NULL,
  `joinDate` date NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(20) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `address` text,
  `salary` decimal(10,2) NOT NULL,
  PRIMARY KEY (`staffID`)
);


DROP TABLE IF EXISTS `class`;
CREATE TABLE `class` (
  `classID` int AUTO_INCREMENT,
  `grade` int NOT NULL,
  `division` varchar(3) NOT NULL,
  PRIMARY KEY (`classID`)
);

DROP TABLE IF EXISTS `student`;
CREATE TABLE `student` (
  `studentID` char(7) NOT NULL PRIMARY KEY ,
  `firstName` varchar(100) NOT NULL,
  `lastName` varchar(100) NOT NULL,
  `dob` date NOT NULL,
  `nic` varchar(20) NOT NULL,
  `enrollment` date NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(20) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `address` text,
  `classID` int NOT NULL,
  `monitor` boolean DEFAULT false,
  CONSTRAINT `student_fk_1` FOREIGN KEY (`classID`) REFERENCES `class` (`classID`) ON DELETE CASCADE ON UPDATE CASCADE
);

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `userID` char(10) NOT NULL,
  `ID` char(7) NOT NULL UNIQUE,
  `username` varchar(20) NOT NULL,
  `password` varchar(255) DEFAULT 'password',
  `role` varchar(10) NOT NULL,
  `img` varchar(100) DEFAULT 'User.jpg',
  `createdAt` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`userID`)
);

-- Admin
INSERT INTO staff (staffID, firstName, lastName, dob, nic, joinDate, phone, email, gender, address, salary)
VALUES 
('ST2401', 'Pakeerathan', 'B', '1990-05-10', '901234567V', '2024-01-01', '0771234567', 'ST2401@school.lk', 'Male', 'Jaffna', 85000.00),
('ST2402', 'Arun', 'J', '1998-09-20', '982345678V', '2024-01-01', '0772345678', 'ST2402@school.lk', 'Male', 'Kaithady', 80000.00),
('ST2403', 'Sivamsan', 'S', '1995-12-05', '953456789V', '2024-01-01', '0773456789', 'ST2403@school.lk', 'Male', 'Mannar', 78000.00),
('ST2404', 'Lowmika', 'A', '1997-07-22', '973567890V', '2024-01-01', '0774567890', 'ST2404@school.lk', 'Female', 'Jaffna', 77000.00),
('ST2405', 'Kajan', 'J', '1985-01-01', '850000000V', '2024-01-01', '0770000000', 'ST2405@school.lk', 'Male', 'Jaffna', 77000.00);


INSERT INTO user (userID, ID, username, password, role, img, createdAt)
VALUES
('user000001', 'ST2401', 'ST2401@school.lk', 'password', 'admin', 'profile/admin1.jpg', '2024-01-01 00:00:00'),
('user000002', 'ST2402', 'ST2402@school.lk', 'password', 'admin', 'profile/user.jpg', '2024-01-01 00:00:00'),
('user000003', 'ST2403', 'ST2403@school.lk', 'password', 'admin', 'profile/user.jpg', '2024-01-01 00:00:00'),
('user000004', 'ST2404', 'ST2404@school.lk', 'password', 'admin', 'profile/user.jpg', '2024-01-01 00:00:00'),
('user000005', 'ST2405', 'ST2405@school.lk', 'password', 'admin', 'profile/user.jpg', '2024-01-01 00:00:00');



-- Librarian
INSERT INTO `staff` (`staffID`, `firstName`, `lastName`, `dob`, `nic`, `joinDate`, `phone`, `email`, `gender`, `address`, `salary`) VALUES
('ST2406', 'Anoji', 'A', '1990-05-12', '902334567V', '2024-01-01', '0771234567', 'ST2406@school.lk', 'Female', 'Jaffna, Nallur', 75000.00),
('ST2407', 'Abeil', 'R', '1988-08-21', '882334568V', '2024-01-01', '0771234568', 'ST2407@school.lk', 'Male', 'Jaffna, Kokuvil ', 76000.00),
('ST2408', 'Jeyanash', 'J', '1992-03-15', '923334569V', '2024-01-01', '0771234569', 'ST2408@school.lk', 'Male', 'Jaffna, Chunnakam ', 74000.00),
('ST2409', 'Vytheki', 'J', '1991-07-10', '912334570V', '2024-01-01', '0771234570', 'ST2409@school.lk', 'Female', 'Jaffna, Vaddukoddai', 75500.00);



INSERT INTO `user` (`userID`, `ID`, `username`, `password`, `role`, `img`, `createdAt`) VALUES
('user000006', 'ST2406', 'ST2406@school.lk', 'password', 'librarian', 'profile/user.jpg', '2024-01-01 00:00:00'),
('user000007', 'ST2407', 'ST2407@school.lk', 'password', 'librarian', 'profile/user.jpg', '2024-01-01 00:00:00'),
('user000008', 'ST2408', 'ST2408@school.lk', 'password', 'librarian', 'profile/user.jpg', '2024-01-01 00:00:00'),
('user000009', 'ST2409', 'ST2409@school.lk', 'password', 'librarian', 'profile/user.jpg', '2024-01-01 00:00:00');

-- Teacher
INSERT INTO `staff` (`staffID`, `firstName`, `lastName`, `dob`, `nic`, `joinDate`, `phone`, `email`, `gender`, `address`, `salary`)
VALUES 
('ST2410', 'Naruto', 'Uzumaki', '1990-10-10', '902334561V', '2024-01-01', '0771234560', 'ST2410@school.lk', 'Male', 'Kopay, Jaffna', 75000.00),
('ST2411', 'Hashirama', 'Senju', '1985-01-15', '902334562V', '2024-01-01', '0771234561', 'ST2411@school.lk', 'Male', 'Nallur, Jaffna', 85000.00),
('ST2412', 'Tobirama', 'Senju', '1987-03-22', '902334563V', '2024-01-01', '0771234562', 'ST2412@school.lk', 'Male', 'Chunnakam, Jaffna', 80000.00),
('ST2413', 'Hiruzen', 'Sarutobi', '1975-05-10', '902334564V', '2024-01-01', '0771234563', 'ST2413@school.lk', 'Male', 'Manipay, Jaffna', 82000.00),
('ST2414', 'Minato', 'Namikaze', '1988-07-18', '902334565V', '2024-01-01', '0771234564', 'ST2414@school.lk', 'Male', 'Vaddukoddai, Jaffna', 78000.00),
('ST2415', 'Tsunade', '', '1986-02-25', '902334566V', '2024-01-01', '0771234565', 'ST2415@school.lk', 'Female', 'Ariyalai, Jaffna', 86000.00),
('ST2416', 'Kakashi', 'Hatake', '1989-11-11', '902334567V', '2024-01-01', '0771234566', 'ST2416@school.lk', 'Male', 'Nainativu, Jaffna', 79000.00),
('ST2417', 'Jiraiya', '', '1979-08-08', '902334568V', '2024-01-01', '0771234567', 'ST2417@school.lk', 'Male', 'Thirunelveli, Jaffna', 81000.00),
('ST2418', 'Orochimaru', '', '1982-06-06', '902334569V', '2024-01-01', '0771234568', 'ST2418@school.lk', 'Male', 'Inuvil, Jaffna', 80500.00),
('ST2419', 'Shikamaru', 'Nara', '1992-12-12', '902334570V', '2024-01-01', '0771234569', 'ST2419@school.lk', 'Male', 'Uduvil, Jaffna', 77000.00),
('ST2420', 'Madara', 'Uchiha', '1983-09-09', '902334571V', '2024-01-01', '0771234570', 'ST2420@school.lk', 'Male', 'Point Pedro, Jaffna', 88000.00);

INSERT INTO `user` (`userID`, `ID`, `username`, `password`, `role`, `img`, `createdAt`)
VALUES 
('user000010', 'ST2410', 'ST2410@school.lk', 'password', 'teacher', 'profile/uzumakiNaruto.jpg', '2024-01-01'),
('user000011', 'ST2411', 'ST2411@school.lk', 'password', 'teacher', 'profile/hashiramaSenju.jpg', '2024-01-01'),
('user000012', 'ST2412', 'ST2412@school.lk', 'password', 'teacher', 'profile/tobiramaSenju.jpg', '2024-01-01'),
('user000013', 'ST2413', 'ST2413@school.lk', 'password', 'teacher', 'profile/hiruzenSarutobi.jpg', '2024-01-01'),
('user000014', 'ST2414', 'ST2414@school.lk', 'password', 'teacher', 'profile/minatoNamikaze.jpg', '2024-01-01'),
('user000015', 'ST2415', 'ST2415@school.lk', 'password', 'teacher', 'profile/tsunade.jpg', '2024-01-01'),
('user000016', 'ST2416', 'ST2416@school.lk', 'password', 'teacher', 'profile/kakashiHatake.jpg', '2024-01-01'),
('user000017', 'ST2417', 'ST2417@school.lk', 'password', 'teacher', 'profile/jiraiya.jpg', '2024-01-01'),
('user000018', 'ST2418', 'ST2418@school.lk', 'password', 'teacher', 'profile/orochimaru.jpg', '2024-01-01'),
('user000019', 'ST2419', 'ST2419@school.lk', 'password', 'teacher', 'profile/shikamaruNara.jpg', '2024-01-01'),
('user000020', 'ST2420', 'ST2420@school.lk', 'password', 'teacher', 'profile/madaraUchiha.jpg', '2024-01-01');

-- Insert sample class data
INSERT INTO class (grade,division )
VALUES
(12, 'M1'),
(12, 'B1'),
(13, 'M1'),
(13, 'B1');

-- clss 1
-- Student 
INSERT INTO student (studentID, firstName, lastName, dob, nic, enrollment, phone, email, gender, address, classID, monitor) VALUES
('ST24001', 'Mitsuki', '', '2006-01-01', '200600000001', '2024-01-02', '0770000001', 'ST24001@school.lk', 'Male', 'Nallur, Jaffna', 1, false),
('ST24002', 'Kawaki', '', '2006-02-01', '200600000002', '2024-01-02', '0770000002', 'ST24002@school.lk', 'Male', 'Chundikuli, Jaffna', 1, false),
('ST24003', 'Temari', '', '2006-03-01', '200600000003', '2024-01-02', '0770000003', 'ST24003@school.lk', 'Female', 'Kokuvil, Jaffna', 1, false),
('ST24004', 'Tenten', '', '2006-04-01', '200600000004', '2024-01-02', '0770000004', 'ST24004@school.lk', 'Female', 'Manipay, Jaffna', 1, false),
('ST24005', 'Neji', 'Hyuga', '2006-05-01', '200600000005', '2024-01-02', '0770000005', 'ST24005@school.lk', 'Male', 'Ariyalai, Jaffna', 1, false),
('ST24006', 'Choji', 'Akimichi', '2006-06-01', '200600000006', '2024-01-02', '0770000006', 'ST24006@school.lk', 'Male', 'Chankanai, Jaffna', 1, false),
('ST24007', 'Ino', 'Yamanaka', '2006-07-01', '200600000007', '2024-01-02', '0770000007', 'ST24007@school.lk', 'Female', 'Uduvil, Jaffna', 1, false),
('ST24008', 'Shino', 'Aburame', '2006-08-01', '200600000008', '2024-01-02', '0770000008', 'ST24008@school.lk', 'Male', 'Thellippalai, Jaffna', 1, false),
('ST24009', 'Boruto', 'Uzumaki', '2006-09-01', '200600000009', '2024-01-02', '0770000009', 'ST24009@school.lk', 'Male', 'Point Pedro, Jaffna', 1, false),
('ST24010', 'Sarada', 'Uchiha', '2006-10-01', '200600000010', '2024-01-02', '0770000010', 'ST24010@school.lk', 'Female', 'Chavakachcheri, Jaffna', 1, false),
('ST24011', 'Kiba', 'Inuzuka', '2006-11-01', '200600000011', '2024-01-02', '0770000011', 'ST24011@school.lk', 'Male', 'Vallai, Jaffna', 1, false),
('ST24012', 'Might', 'Guy', '2006-12-01', '200600000012', '2024-01-02', '0770000012', 'ST24012@school.lk', 'Male', 'Vaddukoddai, Jaffna', 1, false),
('ST24013', 'Obito', 'Uchiha', '2006-01-15', '200600000013', '2024-01-02', '0770000013', 'ST24013@school.lk', 'Male', 'Kopay, Jaffna', 1, false),
('ST24014', 'Konohamaru', 'Sarutobi', '2006-02-15', '200600000014', '2024-01-02', '0770000014', 'ST24014@school.lk', 'Male', 'Navatkuli, Jaffna', 1, false),
('ST24015', 'Itachi', 'Uchiha', '2006-03-15', '200600000015', '2024-01-02', '0770000015', 'ST24015@school.lk', 'Male', 'Kaithady, Jaffna', 1, false),
('ST24016', 'Gaara', '', '2006-04-15', '200600000016', '2024-01-02', '0770000016', 'ST24016@school.lk', 'Male', 'Thirunelvely, Jaffna', 1, false),
('ST24017', 'Hinata', 'Hyuga', '2006-05-15', '200600000017', '2024-01-02', '0770000017', 'ST24017@school.lk', 'Female', 'Urumpirai, Jaffna', 1, false),
('ST24018', 'Rock', 'Lee', '2006-06-15', '200600000018', '2024-01-02', '0770000018', 'ST24018@school.lk', 'Male', 'Maruthanamadam, Jaffna', 1, false),
('ST24019', 'Sakura', 'Haruno', '2006-07-15', '200600000019', '2024-01-02', '0770000019', 'ST24019@school.lk', 'Female', 'Atchuvely, Jaffna', 1, false),
('ST24020', 'Sasuke', 'Uchiha', '2006-08-15', '200600000020', '2024-01-02', '0770000020', 'ST24020@school.lk', 'Male', 'Karainagar, Jaffna', 1, false);

INSERT INTO user (userID, ID, username, password, role, img, createdAt) VALUES
('user000021', 'ST24001', 'ST24001@school.lk', 'password', 'student', 'profile/mitsuki.jpg', '2024-01-02'),
('user000022', 'ST24002', 'ST24002@school.lk', 'password', 'student', 'profile/kawaki.jpg', '2024-01-02'),
('user000023', 'ST24003', 'ST24003@school.lk', 'password', 'student', 'profile/temari.jpg', '2024-01-02'),
('user000024', 'ST24004', 'ST24004@school.lk', 'password', 'student', 'profile/tenten.jpg', '2024-01-02'),
('user000025', 'ST24005', 'ST24005@school.lk', 'password', 'student', 'profile/nejiHyuga.jpg', '2024-01-02'),
('user000026', 'ST24006', 'ST24006@school.lk', 'password', 'student', 'profile/chojiAkimichi.jpg', '2024-01-02'),
('user000027', 'ST24007', 'ST24007@school.lk', 'password', 'student', 'profile/inoYamanaka.jpg', '2024-01-02'),
('user000028', 'ST24008', 'ST24008@school.lk', 'password', 'student', 'profile/shinoAburame.jpg', '2024-01-02'),
('user000029', 'ST24009', 'ST24009@school.lk', 'password', 'student', 'profile/borutoUzumaki.jpg', '2024-01-02'),
('user000030', 'ST24010', 'ST24010@school.lk', 'password', 'student', 'profile/saradaUchiha.jpg', '2024-01-02'),
('user000031', 'ST24011', 'ST24011@school.lk', 'password', 'student', 'profile/kibaInuzuka.jpg', '2024-01-02'),
('user000032', 'ST24012', 'ST24012@school.lk', 'password', 'student', 'profile/mightGuy.jpg', '2024-01-02'),
('user000033', 'ST24013', 'ST24013@school.lk', 'password', 'student', 'profile/obitoUchiha.jpg', '2024-01-02'),
('user000034', 'ST24014', 'ST24014@school.lk', 'password', 'student', 'profile/konohamaruSarutobi.jpg', '2024-01-02'),
('user000035', 'ST24015', 'ST24015@school.lk', 'password', 'student', 'profile/itachiUchiha.jpg', '2024-01-02'),
('user000036', 'ST24016', 'ST24016@school.lk', 'password', 'student', 'profile/gaara.jpg', '2024-01-02'),
('user000037', 'ST24017', 'ST24017@school.lk', 'password', 'student', 'profile/hinataHyuga.jpg', '2024-01-02'),
('user000038', 'ST24018', 'ST24018@school.lk', 'password', 'student', 'profile/rockLee.jpg', '2024-01-02'),
('user000039', 'ST24019', 'ST24019@school.lk', 'password', 'student', 'profile/sakuraHaruno.jpg', '2024-01-02'),
('user000040', 'ST24020', 'ST24020@school.lk', 'password', 'student', 'profile/sasukeUchiha.jpg', '2024-01-02');

-- clss 2
-- STUDENT INSERTS
INSERT INTO  student (studentID, firstName, lastName, dob, nic, enrollment, phone, email, gender, address, classID, monitor) VALUES
('ST24021','Levi','Ackerman','2006-02-12','200612345678','2024-01-02','0771234561','ST24021@school.lk','Male','Kaithady, Jaffna',2,false),
('ST24022','Connie','Springer','2006-05-20','200623456789','2024-01-02','0771234562','ST24022@school.lk','Male','Navatkuli, Jaffna',2,false),
('ST24023','Sasha','Braus','2006-04-14','200634567890','2024-01-02','0771234563','ST24023@school.lk','Female','Inuvil, Jaffna',2,false),
('ST24024','Annie','Leonhart','2006-11-10','200645678901','2024-01-02','0771234564','ST24024@school.lk','Female','Point Pedro, Jaffna',2,false),
('ST24025','Zeke','Yeager','2006-08-03','200656789012','2024-01-02','0771234565','ST24025@school.lk','Male','Chavakachcheri, Jaffna',2,false),
('ST24026','Erwin','Smith','2006-07-27','200667890123','2024-01-02','0771234566','ST24026@school.lk','Male','Vaddukoddai, Jaffna',2,false),
('ST24027','Jean','Kirstein','2006-10-19','200678901234','2024-01-02','0771234567','ST24027@school.lk','Male','Manipay, Jaffna',2,false),
('ST24028','Hange','Zoë','2006-03-15','200689012345','2024-01-02','0771234568','ST24028@school.lk','Female','Uduvil, Jaffna',2,false),
('ST24029','Reiner','Braun','2006-09-23','200690123456','2024-01-02','0771234569','ST24029@school.lk','Male','Nallur, Jaffna',2,false),
('ST24030','Armin','Arlert','2006-01-05','200601234567','2024-01-02','0771234570','ST24030@school.lk','Male','Kodikamam, Jaffna',2,false),
('ST24031','Mikasa','Ackerman','2006-06-12','200612345679','2024-01-02','0771234571','ST24031@school.lk','Female','Chunnakam, Jaffna',2,false),
('ST24032','Eren','Yeager','2006-03-01','200623456780','2024-01-02','0771234572','ST24032@school.lk','Male','Atchuvely, Jaffna',2,false),
('ST24033','Monkey D.','Luffy','2006-04-22','200634567891','2024-01-02','0771234573','ST24033@school.lk','Male','Ariyalai, Jaffna',2,false),
('ST24034','Roronoa','Zoro','2006-12-18','200645678902','2024-01-02','0771234574','ST24034@school.lk','Male','Thirunelvely, Jaffna',2,false),
('ST24035','Sung','JinWoo','2006-07-07','200656789013','2024-01-02','0771234575','ST24035@school.lk','Male','Urumpirai, Jaffna',2,false);

-- USER INSERTS
INSERT INTO user (userID, ID, username, password, role, img, createdAt) VALUES
('user000041','ST24021','ST24021@school.lk','password','student','profile/levi.jpg','2024-01-02'),
('user000042','ST24022','ST24022@school.lk','password','student','profile/connieSpringer.jpg','2024-01-02'),
('user000043','ST24023','ST24023@school.lk','password','student','profile/sashaBraus.jpg','2024-01-02'),
('user000044','ST24024','ST24024@school.lk','password','student','profile/annieLeonhart.jpg','2024-01-02'),
('user000045','ST24025','ST24025@school.lk','password','student','profile/zekeYeager.jpg','2024-01-02'),
('user000046','ST24026','ST24026@school.lk','password','student','profile/erwinSmith.jpg','2024-01-02'),
('user000047','ST24027','ST24027@school.lk','password','student','profile/jeanKirstein.jpg','2024-01-02'),
('user000048','ST24028','ST24028@school.lk','password','student','profile/hangeZoë.jpg','2024-01-02'),
('user000049','ST24029','ST24029@school.lk','password','student','profile/reinerBraun.jpg','2024-01-02'),
('user000050','ST24030','ST24030@school.lk','password','student','profile/arminArlert.jpg','2024-01-02'),
('user000051','ST24031','ST24031@school.lk','password','student','profile/mikasaAckerman.jpg','2024-01-02'),
('user000052','ST24032','ST24032@school.lk','password','student','profile/erenYeager.jpg','2024-01-02'),
('user000053','ST24033','ST24033@school.lk','password','student','profile/monkeyD.Luffy.jpg','2024-01-02'),
('user000054','ST24034','ST24034@school.lk','password','student','profile/roronoaZoro.jpg','2024-01-02'),
('user000055','ST24035','ST24035@school.lk','password','student','profile/sungJinWoo.jpg','2024-01-02');


 -- class 3
 INSERT INTO student (studentID, firstName, lastName, dob, nic, enrollment, phone, email, gender, address, classID, monitor) VALUES
('ST25001', 'Vecna', 'Test', '2007-08-18', '200798037190', '2025-01-02', '0794338834', 'st24036@school.lk', 'Male', '42, Jaffna', 3, false),
('ST25002', 'Vickie', 'Test', '2007-04-27', '200731078164', '2025-01-02', '0743633832', 'st24037@school.lk', 'Male', '9, Jaffna', 3, false),
('ST25003', 'Suzie', 'Test', '2007-12-25', '200708478904', '2025-01-02', '0780225127', 'st24038@school.lk', 'Female', '70, Jaffna', 3, false),
('ST25004', 'Jonathanbyers', 'Test', '2007-01-16', '200742334301', '2025-01-02', '0762429863', 'st24039@school.lk', 'Male', '36, Jaffna', 3, false),
('ST25005', 'Nancywheeler', 'Test', '2007-03-06', '200730733218', '2025-01-02', '0746976755', 'st24040@school.lk', 'Male', '63, Jaffna', 3, false),
('ST25006', 'Steveharrington', 'Test', '2007-09-04', '200715902463', '2025-01-02', '0783910900', 'st24041@school.lk', 'Female', '80, Jaffna', 3, false),
('ST25007', 'Dustinhenderson', 'Test', '2007-03-12', '200739866498', '2025-01-02', '0788752392', 'st24042@school.lk', 'Female', '9, Jaffna', 3, false),
('ST25008', 'Lucassinclair', 'Test', '2007-10-18', '200764354871', '2025-01-02', '0734312990', 'st24043@school.lk', 'Male', '20, Jaffna', 3, false),
('ST25009', 'Maxmayfield', 'Test', '2007-09-17', '200797048012', '2025-01-02', '0798379762', 'st24044@school.lk', 'Female', '46, Jaffna', 3, false),
('ST25010', 'Willbyers', 'Test', '2007-01-02', '200733546788', '2025-01-02', '0793928885', 'st24045@school.lk', 'Female', '100, Jaffna', 3, false),
('ST25011', 'Mikewheeler', 'Test', '2007-12-09', '200782109481', '2025-01-02', '0799488813', 'st24046@school.lk', 'Female', '33, Jaffna', 3, false),
('ST25012', 'Eleven', 'Test', '2007-05-04', '200794889293', '2025-01-02', '0793580153', 'st24047@school.lk', 'Female', '6, Jaffna', 3, false),
('ST25013', 'Joeyking', 'Test', '2007-12-24', '200701276036', '2025-01-02', '0758504204', 'st24048@school.lk', 'Female', '21, Jaffna', 3, false),
('ST25014', 'Jennaortega', 'Test', '2007-02-25', '200739799040', '2025-01-02', '0755182146', 'st24049@school.lk', 'Female', '84, Jaffna', 3, false),
('ST25015', 'Emmamyers', 'Test', '2007-03-14', '200733302878', '2025-01-02', '0785538435', 'st24050@school.lk', 'Male', '70, Jaffna', 3, false),
('ST25016', 'Hunterdoohan', 'Test', '2007-01-08', '200711722217', '2025-01-02', '0761844444', 'st24051@school.lk', 'Male', '11, Jaffna', 3, false),
('ST25017', 'Jacobelordi', 'Test', '2007-11-22', '200732951923', '2025-01-02', '0791366503', 'st24052@school.lk', 'Male', '35, Jaffna', 3, false);


INSERT INTO user (userID, ID, username, password, role, img, createdAt) VALUES
('user000056', 'ST25001', 'st25001@school.lk', 'password', 'student', 'profile/vecna.jpg', '2025-01-02'),
('user000057', 'ST25002', 'st25002@school.lk', 'password', 'student', 'profile/vickie.jpg', '2025-01-02'),
('user000058', 'ST25003', 'st25003@school.lk', 'password', 'student', 'profile/suzie.jpg', '2025-01-02'),
('user000059', 'ST25004', 'st25004@school.lk', 'password', 'student', 'profile/jonathanByers.jpg', '2025-01-02'),
('user000060', 'ST25005', 'st25005@school.lk', 'password', 'student', 'profile/nancyWheeler.jpg', '2025-01-02'),
('user000061', 'ST25006', 'st25006@school.lk', 'password', 'student', 'profile/steveHarrington.jpg', '2025-01-02'),
('user000062', 'ST25007', 'st25007@school.lk', 'password', 'student', 'profile/dustinHenderson.jpg', '2025-01-02'),
('user000063', 'ST25008', 'st25008@school.lk', 'password', 'student', 'profile/lucasSinclair.jpg', '2025-01-02'),
('user000064', 'ST25009', 'st25009@school.lk', 'password', 'student', 'profile/maxMayfield.jpg', '2025-01-02'),
('user000065', 'ST25010', 'st25010@school.lk', 'password', 'student', 'profile/willByers.jpg', '2025-01-02'),
('user000066', 'ST25011', 'st25011@school.lk', 'password', 'student', 'profile/mikeWheeler.jpg', '2025-01-02'),
('user000067', 'ST25012', 'st25012@school.lk', 'password', 'student', 'profile/eleven.jpg', '2025-01-02'),
('user000068', 'ST25013', 'st25013@school.lk', 'password', 'student', 'profile/joeyKing.jpg', '2025-01-02'),
('user000069', 'ST25014', 'st25014@school.lk', 'password', 'student', 'profile/jennaOrtega.jpg', '2025-01-02'),
('user000070', 'ST25015', 'st25015@school.lk', 'password', 'student', 'profile/emmaMyers.jpg', '2025-01-02'),
('user000071', 'ST25016', 'st25016@school.lk', 'password', 'student', 'profile/hunterDoohan.jpg', '2025-01-02'),
('user000072', 'ST25017', 'st25017@school.lk', 'password', 'student', 'profile/jacobElordi.jpg', '2025-01-02');


-- class 4
-- Students & Users
INSERT INTO `student` (`studentID`, `firstName`, `lastName`, `dob`, `nic`, `enrollment`, `phone`, `email`, `gender`, `address`, `classID`, `monitor`)
VALUES
('ST25018', 'Genshirou', 'Saji', '2007-03-15', '200712345678', '2025-01-02', '0771234567', 'ST24053@school.lk', 'male', 'Kaithady, Jaffna', 4, false),
('ST25019', 'Yuuto', 'Kiba', '2007-06-10', '200723456789', '2025-01-02', '0772234567', 'ST24054@school.lk', 'male', 'Nallur, Jaffna', 4, false),
('ST25020', 'Ravel', 'Phoenix', '2007-08-25', '200734567890', '2025-01-02', '0773234567', 'ST24055@school.lk', 'female', 'Chunnakam, Jaffna', 4, false),
('ST25021', 'Asia', 'Argento', '2007-04-22', '200745678901', '2025-01-02', '0774234567', 'ST24056@school.lk', 'female', 'Kopay, Jaffna', 4, false),
('ST25022', 'Koneko', 'Toujou', '2007-11-01', '200756789012', '2025-01-02', '0775234567', 'ST24057@school.lk', 'female', 'Vannarpannai, Jaffna', 4, false),
('ST25023', 'Rias', 'Gremory', '2007-12-12', '200767890123', '2025-01-02', '0776234567', 'ST24058@school.lk', 'female', 'Nallur, Jaffna', 4, false),
('ST25024', 'Issei', 'Hyoudou', '2007-07-07', '200778901234', '2025-01-02', '0777234567', 'ST24059@school.lk', 'male', 'Chavakachcheri, Jaffna', 4, false),
('ST25025', 'Akeno', 'Himejima', '2007-09-30', '200789012345', '2025-01-02', '0778234567', 'ST24060@school.lk', 'female', 'Kaithady North, Jaffna', 4, false),
('ST25026', 'Momo', 'Yaoyorozu', '2007-05-13', '200790123456', '2025-01-02', '0779234567', 'ST24061@school.lk', 'female', 'Manipay, Jaffna', 4, false),
('ST25027', 'Denki', 'Kaminari', '2007-10-20', '200701234567', '2025-01-02', '0781234567', 'ST24062@school.lk', 'male', 'Uduvil, Jaffna', 4, false),
('ST25028', 'Tenya', 'Iida', '2007-01-02', '200712345679', '2025-01-02', '0782234567', 'ST24063@school.lk', 'male', 'Chunnakam, Jaffna', 4, false),
('ST25029', 'Ochaco', 'Uraraka', '2007-02-14', '200723456780', '2025-01-02', '0783234567', 'ST24064@school.lk', 'female', 'Atchuvely, Jaffna', 4, false),
('ST25030', 'Shoto', 'Todoroki', '2007-03-23', '200734567891', '2025-01-02', '0784234567', 'ST24065@school.lk', 'male', 'Kopay East, Jaffna', 4, false),
('ST25031', 'Katsuki', 'Bakugou', '2007-06-18', '200745678902', '2025-01-02', '0785234567', 'ST24066@school.lk', 'male', 'Sandilipay, Jaffna', 4, false),
('ST25032', 'Izuku', 'Midoriya', '2007-12-31', '200756789013', '2025-01-02', '0786234567', 'ST24067@school.lk', 'male', 'Vaddukoddai, Jaffna', 4, false);

INSERT INTO `user` (`userID`, `ID`, `username`, `password`, `role`, `img`, `createdAt`)
VALUES
('user000073', 'ST25018', 'ST25018@school.lk', 'password', 'student', 'profile/genshirouSaji.jpg', '2025-01-02'),
('user000074', 'ST25019', 'ST25019@school.lk', 'password', 'student', 'profile/yuutoKiba.jpg', '2025-01-02'),
('user000075', 'ST25020', 'ST25020@school.lk', 'password', 'student', 'profile/ravelPhoenix.jpg', '2025-01-02'),
('user000076', 'ST25021', 'ST225021@school.lk', 'password', 'student', 'profile/asiaArgento.jpg', '2025-01-02'),
('user000077', 'ST25022', 'ST25022@school.lk', 'password', 'student', 'profile/konekoToujou.jpg', '2025-01-02'),
('user000078', 'ST25023', 'ST25023@school.lk', 'password', 'student', 'profile/riasGremory.jpg', '2025-01-02'),
('user000079', 'ST25024', 'ST25024@school.lk', 'password', 'student', 'profile/isseiHyoudou.jpg', '2025-01-02'),
('user000080', 'ST25025', 'ST25025@school.lk', 'password', 'student', 'profile/akenoHimejima.jpg', '2025-01-02'),
('user000081', 'ST25026', 'ST25026@school.lk', 'password', 'student', 'profile/momoYaoyorozu.jpg', '2025-01-02'),
('user000082', 'ST25027', 'ST25027@school.lk', 'password', 'student', 'profile/denkiKaminari.jpg', '2025-01-02'),
('user000083', 'ST25028', 'ST25028@school.lk', 'password', 'student', 'profile/tenyaIida.jpg', '2025-01-02'),
('user000084', 'ST25029', 'ST25029@school.lk', 'password', 'student', 'profile/ochacoUraraka.jpg', '2025-01-02'),
('user000085', 'ST25030', 'ST25030@school.lk', 'password', 'student', 'profile/shotoTodoroki.jpg', '2025-01-02'),
('user000086', 'ST25031', 'ST25031@school.lk', 'password', 'student', 'profile/katsukiBakugou.jpg', '2025-01-02'),
('user000087', 'ST25032', 'ST25032@school.lk', 'password', 'student', 'profile/izukuMidoriya.jpg', '2025-01-02');



DROP TRIGGER IF EXISTS before_insert_staff;
DELIMITER $$

CREATE TRIGGER before_insert_staff
BEFORE INSERT ON staff
FOR EACH ROW
BEGIN
    DECLARE next_id INT;
    DECLARE year_prefix VARCHAR(4);
    DECLARE generated_userID VARCHAR(10);

    -- Get the last two digits of the current year (e.g., 2025 → 25)
    SET year_prefix = RIGHT(YEAR(CURDATE()), 2);

    -- Get the next available staff ID for the current year
    SELECT COALESCE(MAX(CAST(SUBSTRING(staffID, 5, 2) AS UNSIGNED)), 0) + 1 
    INTO next_id
    FROM staff
    WHERE SUBSTRING(staffID, 3, 2) = year_prefix;

    -- Generate the staffID in format STYYNN
    SET NEW.staffID = CONCAT('ST', year_prefix, LPAD(next_id, 2, '0'));

    -- Generate email in the format staffID@school.lk
    SET NEW.email = CONCAT(NEW.staffID, '@school.lk');

    -- Generate userID for the user table
    SELECT CONCAT('user', LPAD(COALESCE(MAX(CAST(SUBSTRING(userID, 5) AS UNSIGNED)), 0) + 1, 6, '0'))
    INTO generated_userID
    FROM user;

    -- Insert the generated user into the `user` table
    INSERT INTO user (userID, ID,username, password, role, img, createdAt)
    VALUES (generated_userID,NEW.staffID ,NEW.email, 'password', 'teacher', 'profile/User.jpg', NOW());
END $$

DELIMITER ;


DROP TRIGGER IF EXISTS before_insert_student;

DELIMITER $$

CREATE TRIGGER before_insert_student
BEFORE INSERT ON student
FOR EACH ROW
BEGIN
    DECLARE next_id INT;
    DECLARE year_prefix VARCHAR(4);
    DECLARE generated_userID VARCHAR(10);

    -- Get the last two digits of the current year (e.g., 2025 → 25)
    SET year_prefix = RIGHT(YEAR(CURDATE()), 2);

    -- Get the next available student ID for the current year
    SELECT COALESCE(MAX(CAST(SUBSTRING(studentID, 5, 3) AS UNSIGNED)), 0) + 1 
    INTO next_id
    FROM student
    WHERE SUBSTRING(studentID, 3, 2) = year_prefix;

    -- Generate the studentID in format STYYNNN
    SET NEW.studentID = CONCAT('ST', year_prefix, LPAD(next_id, 3, '0'));

    -- Generate email in the format studentID@school.lk
    SET NEW.email = CONCAT(NEW.studentID, '@school.lk');

    -- Generate userID for the user table
    SELECT CONCAT('user', LPAD(COALESCE(MAX(CAST(SUBSTRING(userID, 5) AS UNSIGNED)), 0) + 1, 6, '0'))
    INTO generated_userID
    FROM user;


    -- Insert the generated user into the `user` table
    INSERT INTO user (userID, ID,username, password, role, img, createdAt)
    VALUES (generated_userID,NEW.studentID, NEW.email, 'password', 'student', 'profile/User.jpg', NOW());
END $$

DELIMITER ;

DROP PROCEDURE IF EXISTS updateMonitor;

DELIMITER $$
CREATE PROCEDURE updateMonitor(
    IN p_studentID CHAR(7), 
    IN p_gender VARCHAR(10)
)
BEGIN
    DECLARE v_classID INT;

    -- Step 1: Get the classID of the student with the given studentID
    SELECT classID INTO v_classID
    FROM student
    WHERE studentID = p_studentID;

    -- Step 2: Set the monitor status of the same-gender students in the same class to false
    UPDATE student
    SET monitor = FALSE
    WHERE classID = v_classID
      AND gender = p_gender
      AND studentID != p_studentID;  -- Ensure we don't update the student's own record

    -- Step 3: Set the monitor status of the given student to true
    UPDATE student
    SET monitor = TRUE
    WHERE studentID = p_studentID
      AND classID = v_classID
      AND gender = p_gender;  -- Ensure the student is the correct gender for the class

END $$
DELIMITER ;

-- CALL updateMonitor('ST25003', 'Male');

DROP TABLE IF EXISTS `subject`;
CREATE TABLE `subject` (
  `subjectID` INT AUTO_INCREMENT PRIMARY KEY,
  `subjectCode` VARCHAR(10) NOT NULL UNIQUE,
  `subjectName` VARCHAR(100) NOT NULL
);

INSERT INTO `subject` (`subjectCode`, `subjectName`) VALUES
-- Science Stream
('ALPHY', 'Physics'),
('ALCHE', 'Chemistry'),
('ALBIO', 'Biology'),
('ALCMT', 'Combined Mathematics'),
('ALICT', 'Information and Communication Technology'),
('ALAGR', 'Agriculture'),
('ALGEN', 'General English'),

-- Commerce Stream
('ALACC', 'Accounting'),
('ALBST', 'Business Studies'),
('ALECO', 'Economics'),

-- Arts Stream
('ALSIN', 'Sinhala Literature'),
('ALTML', 'Tamil Literature'),
('ALENG', 'English Literature'),
('ALHIS', 'History'),
('ALGEO', 'Geography'),
('ALLOG', 'Logic and Scientific Method'),
('ALPOL', 'Political Science'),
('ALBUD', 'Buddhist Civilization'),
('ALCHR', 'Christian Civilization'),
('ALISL', 'Islamic Civilization'),
('ALHIN', 'Hindu Civilization'),
('ALSOC', 'Sociology'),
('ALART', 'Art'),
('ALMUS', 'Music'),
('ALDAN', 'Dancing'),
('ALDRA', 'Drama and Theatre'),

-- Technology Stream
('ALENGT', 'Engineering Technology'),
('ALBIOT', 'Bio-System Technology');

DROP TABLE IF EXISTS `subject_Teacher`;
CREATE TABLE `subject_Teacher` (
  `subjectID` INT NOT NULL,
  `teacherID` VARCHAR(6) NOT NULL,
  `classID` INT NOT NULL,
  PRIMARY KEY (subjectID, teacherID, classID),  -- Composite Primary Key
  CONSTRAINT subjectTeacher_fk_1 FOREIGN KEY (subjectID) REFERENCES subject (subjectID) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT subjectTeacher_fk_2 FOREIGN KEY (teacherID) REFERENCES staff (staffID) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT subjectTeacher_fk_3 FOREIGN KEY (classID) REFERENCES class (classID) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO `subject_teacher` (`subjectID`, `teacherID`, `classID`) VALUES
(1, 'ST2410', 1),
(2, 'ST2411', 1),
(4, 'ST2412', 1),
(7, 'ST2413', 1),

(1, 'ST2410', 2),
(2, 'ST2411', 2),
(3, 'ST2412', 2),
(7, 'ST2413', 2),

(1, 'ST2410', 3),
(2, 'ST2411', 3),
(4, 'ST2415', 3),
(7, 'ST2413', 3),

(1, 'ST2410', 4),
(2, 'ST2411', 4),
(3, 'ST2412', 4),
(7, 'ST2413', 4);

DROP PROCEDURE IF EXISTS getTeacherSubjectClasses;

DELIMITER $$
CREATE PROCEDURE getTeacherSubjectClasses(IN teacherID_param CHAR(6))
BEGIN
    SELECT 
	    su.subjectID, 
        su.subjectCode, 
        su.subjectName, 
        c.classID , 
        c.grade, 
        c.division
    FROM subject_Teacher st 
    JOIN subject su ON st.subjectID = su.subjectID 
    JOIN class c ON c.classID = st.classID 
    WHERE st.teacherID = teacherID_param;
END $$
DELIMITER ;

-- CALL getTeacherSubjectClasses('ST2510');

DROP TABLE IF EXISTS `contacts`;
CREATE TABLE `contacts` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `user_id` VARCHAR(20) NOT NULL,
    `user_role` VARCHAR(20) NOT NULL,
    `message` TEXT NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `is_read` BOOLEAN DEFAULT FALSE
);

DROP TABLE IF EXISTS `attendance`;
CREATE TABLE `attendance` (
    `attendanceID` INT AUTO_INCREMENT PRIMARY KEY,
    `studentID` CHAR(7) NOT NULL,
    `classID` INT NOT NULL,
	`subjectID` INT NOT NULL,
    date DATE NOT NULL,
    status ENUM('Present','Absent') NOT NULL,
    CONSTRAINT `attendance_fk_1`FOREIGN KEY (`studentID`) REFERENCES `student`(`studentID`)ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `attendance_fk_2`FOREIGN KEY (`classID`) REFERENCES `class`(`classID`)ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `attendance_fk_3` FOREIGN KEY (`subjectID`) REFERENCES `subject` (`subjectID`) ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE (`classID`,`studentID`,`subjectID`, `date`)
);

DROP TABLE IF EXISTS `semester`;
CREATE TABLE `semester` (
 `semesterID` INT NOT NULL AUTO_INCREMENT,
  `semester` INT NOT NULL,
  `startDate` date NOT NULL,
  `endDate` date NOT NULL,
  PRIMARY KEY (`semesterID`)
);

INSERT INTO `semester` (`semester`, `startDate`, `endDate`) VALUES
(1, '2024-01-02', '2024-04-30'),
(2, '2024-05-02', '2024-07-30'),
(3, '2024-09-01', '2024-11-30'),
(1, '2025-01-02', '2025-05-31'),
(2, '2025-05-02', '2025-07-30'),
(3, '2025-09-01', '2025-11-30');


SET GLOBAL event_scheduler = ON;

DROP EVENT IF EXISTS insert_new_semesters;

DELIMITER $$

CREATE EVENT IF NOT EXISTS insert_semesters_yearly
ON SCHEDULE
    EVERY 1 YEAR
    STARTS TIMESTAMP(DATE_FORMAT(NOW(), '%Y-12-31 23:59:00'))
DO
BEGIN
  -- Insert new semester rows based on the latest year's values
  INSERT INTO semester (semester, startDate, endDate)
  SELECT 
    semester,
    DATE_ADD(startDate, INTERVAL 1 YEAR),
    DATE_ADD(endDate, INTERVAL 1 YEAR)
  FROM semester
  WHERE YEAR(startDate) = YEAR(CURDATE());
END$$

DELIMITER ;

DROP TABLE IF EXISTS Semester_Performance;
CREATE TABLE Semester_Performance (
    recordID INT AUTO_INCREMENT PRIMARY KEY,
    studentID VARCHAR(7) NOT NULL,
    classID INT NOT NULL,
    subjectID INT NOT NULL,
	semesterID INT NOT NULL,
    semesterNumber INT NOT NULL ,
    attendance DOUBLE DEFAULT NULL ,
    marks DOUBLE DEFAULT NULL,
	unique (`studentID`,`classID`,`subjectID`,`semesterID` ),  -- Composite Primary Key
	CONSTRAINT `SemesterPerformance_fk_1`FOREIGN KEY (studentID) REFERENCES student(studentID)ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `SemesterPerformance_fk_2`FOREIGN KEY (subjectID) REFERENCES subject(subjectID)ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `SemesterPerformance_fk_3`FOREIGN KEY (semesterID) REFERENCES semester(semesterID)ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `SemesterPerformance_fk_4` FOREIGN KEY (classID) REFERENCES class (classID) ON DELETE CASCADE ON UPDATE CASCADE
);

DROP TABLE IF EXISTS `subject_Student`;
CREATE TABLE `subject_Student` (
  `subjectID` INT NOT NULL,
  `studentID` VARCHAR(7) NOT NULL,
  PRIMARY KEY (`subjectID`, `studentID`),  -- Composite Primary Key
  CONSTRAINT `subjectStudent_fk_1` FOREIGN KEY (`subjectID`) REFERENCES `subject` (`subjectID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `subjectStudent_fk_2` FOREIGN KEY (`studentID`) REFERENCES `student` (`studentID`) ON DELETE CASCADE ON UPDATE CASCADE
);


-- class 1
INSERT INTO subject_Student (subjectID, studentID) VALUES
(4, 'ST24001'), (7, 'ST24001'), (2, 'ST24001'), (1, 'ST24001'),
(4, 'ST24002'), (7, 'ST24002'), (2, 'ST24002'), (1, 'ST24002'),
(4, 'ST24003'), (7, 'ST24003'), (2, 'ST24003'), (1, 'ST24003'),
(4, 'ST24004'), (7, 'ST24004'), (2, 'ST24004'), (1, 'ST24004'),
(4, 'ST24005'), (7, 'ST24005'), (2, 'ST24005'), (1, 'ST24005'),
(4, 'ST24006'), (7, 'ST24006'), (2, 'ST24006'), (1, 'ST24006'),
(4, 'ST24007'), (7, 'ST24007'), (2, 'ST24007'), (1, 'ST24007'),
(4, 'ST24008'), (7, 'ST24008'), (2, 'ST24008'), (1, 'ST24008'),
(4, 'ST24009'), (7, 'ST24009'), (2, 'ST24009'), (1, 'ST24009'),
(4, 'ST24010'), (7, 'ST24010'), (2, 'ST24010'), (1, 'ST24010'),
(4, 'ST24011'), (7, 'ST24011'), (2, 'ST24011'), (1, 'ST24011'),
(4, 'ST24012'), (7, 'ST24012'), (2, 'ST24012'), (1, 'ST24012'),
(4, 'ST24013'), (7, 'ST24013'), (2, 'ST24013'), (1, 'ST24013'),
(4, 'ST24014'), (7, 'ST24014'), (2, 'ST24014'), (1, 'ST24014'),
(4, 'ST24015'), (7, 'ST24015'), (2, 'ST24015'), (1, 'ST24015'),
(4, 'ST24016'), (7, 'ST24016'), (2, 'ST24016'), (1, 'ST24016'),
(4, 'ST24017'), (7, 'ST24017'), (2, 'ST24017'), (1, 'ST24017'),
(4, 'ST24018'), (7, 'ST24018'), (2, 'ST24018'), (1, 'ST24018'),
(4, 'ST24019'), (7, 'ST24019'), (2, 'ST24019'), (1, 'ST24019'),
(4, 'ST24020'), (7, 'ST24020'), (2, 'ST24020'), (1, 'ST24020');

-- class 2
INSERT INTO subject_Student VALUES
(1, 'ST24021'), (2, 'ST24021'), (3, 'ST24021'), (7, 'ST24021'),
(1, 'ST24022'), (2, 'ST24022'), (3, 'ST24022'), (7, 'ST24022'),
(1, 'ST24023'), (2, 'ST24023'), (3, 'ST24023'), (7, 'ST24023'),
(1, 'ST24024'), (2, 'ST24024'), (3, 'ST24024'), (7, 'ST24024'),
(1, 'ST24025'), (2, 'ST24025'), (3, 'ST24025'), (7, 'ST24025'),
(1, 'ST24026'), (2, 'ST24026'), (3, 'ST24026'), (7, 'ST24026'),
(1, 'ST24027'), (2, 'ST24027'), (3, 'ST24027'), (7, 'ST24027'),
(1, 'ST24028'), (2, 'ST24028'), (3, 'ST24028'), (7, 'ST24028'),
(1, 'ST24029'), (2, 'ST24029'), (3, 'ST24029'), (7, 'ST24029'),
(1, 'ST24030'), (2, 'ST24030'), (3, 'ST24030'), (7, 'ST24030'),
(1, 'ST24031'), (2, 'ST24031'), (3, 'ST24031'), (7, 'ST24031'),
(1, 'ST24032'), (2, 'ST24032'), (3, 'ST24032'), (7, 'ST24032'),
(1, 'ST24033'), (2, 'ST24033'), (3, 'ST24033'), (7, 'ST24033'),
(1, 'ST24034'), (2, 'ST24034'), (3, 'ST24034'), (7, 'ST24034'),
(1, 'ST24035'), (2, 'ST24035'), (3, 'ST24035'), (7, 'ST24035');

-- class 3
INSERT INTO subject_Student (subjectID, studentID) VALUES
(3, 'ST25001'), (1, 'ST25001'), (7, 'ST25001'), (2, 'ST25001'),
(3, 'ST25002'), (1, 'ST25002'), (7, 'ST25002'), (2, 'ST25002'),
(3, 'ST25003'), (1, 'ST25003'), (7, 'ST25003'), (2, 'ST25003'),
(3, 'ST25004'), (1, 'ST25004'), (7, 'ST25004'), (2, 'ST25004'),
(3, 'ST25005'), (1, 'ST25005'), (7, 'ST25005'), (2, 'ST25005'),
(3, 'ST25006'), (1, 'ST25006'), (7, 'ST25006'), (2, 'ST25006'),
(3, 'ST25007'), (1, 'ST25007'), (7, 'ST25007'), (2, 'ST25007'),
(3, 'ST25008'), (1, 'ST25008'), (7, 'ST25008'), (2, 'ST25008'),
(3, 'ST25009'), (1, 'ST25009'), (7, 'ST25009'), (2, 'ST25009'),
(3, 'ST25010'), (1, 'ST25010'), (7, 'ST25010'), (2, 'ST25010'),
(3, 'ST25011'), (1, 'ST25011'), (7, 'ST25011'), (2, 'ST25011'),
(3, 'ST25012'), (1, 'ST25012'), (7, 'ST25012'), (2, 'ST25012'),
(3, 'ST25013'), (1, 'ST25013'), (7, 'ST25013'), (2, 'ST25013'),
(3, 'ST25014'), (1, 'ST25014'), (7, 'ST25014'), (2, 'ST25014'),
(3, 'ST25015'), (1, 'ST25015'), (7, 'ST25015'), (2, 'ST25015'),
(3, 'ST25016'), (1, 'ST25016'), (7, 'ST25016'), (2, 'ST25016'),
(3, 'ST25017'), (1, 'ST25017'), (7, 'ST25017'), (2, 'ST25017');

-- class 4
INSERT INTO `subject_Student` (`subjectID`, `studentID`)
VALUES
(3, 'ST25018'),(1, 'ST25018'),(7, 'ST25018'),(2, 'ST25018'),
(3, 'ST25019'),(1, 'ST25019'),(7, 'ST25019'),(2, 'ST25019'),
(3, 'ST25020'),(1, 'ST25020'),(7, 'ST25020'),(2, 'ST25020'),
(3, 'ST25021'),(1, 'ST25021'),(7, 'ST25021'),(2, 'ST25021'),
(3, 'ST25022'),(1, 'ST25022'),(7, 'ST25022'),(2, 'ST25022'),
(3, 'ST25023'),(1, 'ST25023'),(7, 'ST25023'),(2, 'ST25023'),
(3, 'ST25024'),(1, 'ST25024'),(7, 'ST25024'),(2, 'ST25024'),
(3, 'ST25025'),(1, 'ST25025'),(7, 'ST25025'),(2, 'ST25025'),
(3, 'ST25026'),(1, 'ST25026'),(7, 'ST25026'),(2, 'ST25026'),
(3, 'ST25027'),(1, 'ST25027'),(7, 'ST25027'),(2, 'ST25027'),
(3, 'ST25028'),(1, 'ST25028'),(7, 'ST25028'),(2, 'ST25028'),
(3, 'ST25029'),(1, 'ST25029'),(7, 'ST25029'),(2, 'ST25029'),
(3, 'ST25030'),(1, 'ST25030'),(7, 'ST25030'),(2, 'ST25030'),
(3, 'ST25031'),(1, 'ST25031'),(7, 'ST25031'),(2, 'ST25031'),
(3, 'ST25032'),(1, 'ST25032'),(7, 'ST25032'),(2, 'ST25032');


DROP PROCEDURE IF EXISTS getClassSubjectStudentReport;
 
 DELIMITER $$

CREATE PROCEDURE getClassSubjectStudentReport(
    IN in_classID INT,
    IN in_subjectID INT
)
BEGIN
    SELECT 
        s.studentID,
        s.firstName,
        s.lastName,
        s.phone,
        s.dob,
        s.address,
        u.img,
        
        -- Attendance and Marks for each semester
        MAX(CASE WHEN sp.semesterNumber = 1 THEN sp.attendance END) AS semester1_attendance,
        MAX(CASE WHEN sp.semesterNumber = 1 THEN sp.marks END) AS semester1_marks,
        
        MAX(CASE WHEN sp.semesterNumber = 2 THEN sp.attendance END) AS semester2_attendance,
        MAX(CASE WHEN sp.semesterNumber = 2 THEN sp.marks END) AS semester2_marks,
        
        MAX(CASE WHEN sp.semesterNumber = 3 THEN sp.attendance END) AS semester3_attendance,
        MAX(CASE WHEN sp.semesterNumber = 3 THEN sp.marks END) AS semester3_marks,
        
        MAX(CASE WHEN sp.semesterNumber = 4 THEN sp.attendance END) AS semester4_attendance,
        MAX(CASE WHEN sp.semesterNumber = 4 THEN sp.marks END) AS semester4_marks,
        
        MAX(CASE WHEN sp.semesterNumber = 5 THEN sp.attendance END) AS semester5_attendance,
        MAX(CASE WHEN sp.semesterNumber = 5 THEN sp.marks END) AS semester5_marks,
        
        MAX(CASE WHEN sp.semesterNumber = 6 THEN sp.attendance END) AS semester6_attendance,
        MAX(CASE WHEN sp.semesterNumber = 6 THEN sp.marks END) AS semester6_marks,
        
        -- Separate subject columns
        MAX(CASE WHEN rn = 1 THEN sub.subjectName END) AS subject1,
        MAX(CASE WHEN rn = 2 THEN sub.subjectName END) AS subject2,
        MAX(CASE WHEN rn = 3 THEN sub.subjectName END) AS subject3,
        MAX(CASE WHEN rn = 4 THEN sub.subjectName END) AS subject4

    FROM student s
    JOIN user u ON s.studentID = u.ID
    LEFT JOIN Semester_Performance sp ON s.studentID = sp.studentID 
        AND sp.subjectID = in_subjectID 
        AND sp.classID = in_classID
    LEFT JOIN (
        SELECT 
            ss.studentID, 
            sub.subjectName,
            ROW_NUMBER() OVER (PARTITION BY ss.studentID ORDER BY sub.subjectName) AS rn
        FROM subject_Student ss
        JOIN subject sub ON ss.subjectID = sub.subjectID
    ) AS sub ON s.studentID = sub.studentID
    
    WHERE s.classID = in_classID
    GROUP BY s.studentID;

END $$
DELIMITER ;

-- CALL getClassSubjectStudentReport(4, 1);


DROP TRIGGER IF EXISTS `calculate_attendance_percentage`;
DELIMITER $$
CREATE TRIGGER calculate_attendance_percentage
AFTER INSERT ON attendance
FOR EACH ROW
BEGIN
    DECLARE semID INT;
    DECLARE semesterStart DATE;
    DECLARE semesterEnd DATE;
    DECLARE semNumber INT;
    DECLARE totalDays INT;
    DECLARE presentDays INT;
    DECLARE attendancePercentage DOUBLE;

    -- Step 1: Get the semesterID and its date range
    SELECT semesterID, startDate, endDate INTO semID, semesterStart, semesterEnd
    FROM semester
    WHERE NEW.date BETWEEN startDate AND endDate
    LIMIT 1;

    -- Step 2: Calculate how many semesters have passed since the student's start date
    SELECT COUNT(*) INTO semNumber
    FROM semester
    WHERE startDate >= (
        SELECT enrollment FROM student WHERE studentID = NEW.studentID
    )
    AND endDate <= semesterEnd;

    -- Step 3: Count total attendance entries in this semester
    SELECT COUNT(*) INTO totalDays
    FROM attendance
    WHERE studentID = NEW.studentID
      AND classID = NEW.classID
      AND subjectID = NEW.subjectID
      AND date BETWEEN semesterStart AND semesterEnd;

    -- Step 4: Count present days
    SELECT COUNT(*) INTO presentDays
    FROM attendance
    WHERE studentID = NEW.studentID
      AND classID = NEW.classID
      AND subjectID = NEW.subjectID
      AND status = 'Present'
      AND date BETWEEN semesterStart AND semesterEnd;

    -- Step 5: Calculate attendance percentage
    IF totalDays > 0 THEN
        SET attendancePercentage = (presentDays / totalDays) * 100;
    ELSE
        SET attendancePercentage = 0;
    END IF;

    -- Step 6: Insert or update Semester_Performance
    INSERT INTO Semester_Performance (
        studentID, classID, subjectID, semesterID, semesterNumber, attendance
    )
    VALUES (
        NEW.studentID, NEW.classID, NEW.subjectID, semID, semNumber, attendancePercentage
    )
    ON DUPLICATE KEY UPDATE
        attendance = attendancePercentage;

END$$
DELIMITER ;


CREATE TABLE exam (
    examID INT AUTO_INCREMENT PRIMARY KEY,
    classID INT NOT NULL,
    subjectID INT NOT NULL,
    semester INT NOT NULL,
    CONSTRAINT exam_fk_1 FOREIGN KEY (classID) REFERENCES class(classID) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT exam_fk_2 FOREIGN KEY (subjectID) REFERENCES subject(subjectID) 
        ON DELETE CASCADE ON UPDATE CASCADE
);


-- class 1
-- semester 1  in2024
INSERT INTO attendance (studentID, classID, subjectID, date, status)
SELECT 
    studentID, 
    1 AS classID, 
    subjectID, 
    DATE_ADD('2024-01-02', INTERVAL (n.n * 5 + s.offset) DAY) AS class_date, 
    IF(RAND() < 0.7, 'Present', 'Absent') AS status
FROM 
    (SELECT 'ST24001' AS studentID UNION ALL SELECT 'ST24002' UNION ALL SELECT 'ST24003' UNION ALL 
     SELECT 'ST24004' UNION ALL SELECT 'ST24005' UNION ALL SELECT 'ST24006' UNION ALL SELECT 'ST24007' UNION ALL 
     SELECT 'ST24008' UNION ALL SELECT 'ST24009' UNION ALL SELECT 'ST24010' UNION ALL SELECT 'ST24011' UNION ALL 
     SELECT 'ST24012' UNION ALL SELECT 'ST24013' UNION ALL SELECT 'ST24014' UNION ALL SELECT 'ST24015' UNION ALL 
     SELECT 'ST24016' UNION ALL SELECT 'ST24017' UNION ALL SELECT 'ST24018' UNION ALL SELECT 'ST24019' UNION ALL 
     SELECT 'ST24020') AS students,

    (SELECT 0 AS n UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4) AS n,

    (SELECT 1 AS subjectID, 0 AS offset UNION 
     SELECT 2, 1 UNION 
     SELECT 4, 2 UNION 
     SELECT 7, 3) AS s

WHERE DATE_ADD('2024-01-02', INTERVAL (n.n * 5 + s.offset) DAY) <= '2024-04-30'
ORDER BY studentID, subjectID, class_date;




-- class 1
-- semester 2 in2024
INSERT INTO attendance (studentID, classID, subjectID, date, status)
SELECT 
    studentID, 
    1 AS classID, 
    subjectID, 
    DATE_ADD('2024-05-02', INTERVAL (n.n * 5 + s.offset) DAY) AS class_date, 
   IF(RAND() < 0.75, 'Present', 'Absent') AS status
FROM 
    (SELECT 'ST24001' AS studentID UNION ALL SELECT 'ST24002' UNION ALL SELECT 'ST24003' UNION ALL 
     SELECT 'ST24004' UNION ALL SELECT 'ST24005' UNION ALL SELECT 'ST24006' UNION ALL SELECT 'ST24007' UNION ALL 
     SELECT 'ST24008' UNION ALL SELECT 'ST24009' UNION ALL SELECT 'ST24010' UNION ALL SELECT 'ST24011' UNION ALL 
     SELECT 'ST24012' UNION ALL SELECT 'ST24013' UNION ALL SELECT 'ST24014' UNION ALL SELECT 'ST24015' UNION ALL 
     SELECT 'ST24016' UNION ALL SELECT 'ST24017' UNION ALL SELECT 'ST24018' UNION ALL SELECT 'ST24019' UNION ALL 
     SELECT 'ST24020') AS students,

   (SELECT 0 AS n UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4) AS n,

    (SELECT 1 AS subjectID, 0 AS offset UNION 
     SELECT 2, 1 UNION 
     SELECT 4, 2 UNION 
     SELECT 7, 3) AS s

WHERE DATE_ADD('2024-05-02', INTERVAL (n.n * 5 + s.offset) DAY) <= '2024-07-30'
ORDER BY studentID, subjectID, class_date;

-- class 1
-- semester 3 in2024
-- Insert attendance for Class ID 1, Subject ID 1, for all students in Semester 3 (2024-09-01 to 2024-11-30)
INSERT INTO attendance (studentID, classID, subjectID, date, status)
SELECT 
    studentID, 
    1 AS classID, 
    subjectID, 
    DATE_ADD('2024-09-01', INTERVAL (n.n * 5 + subject_offset) DAY) AS class_date, 
    IF(RAND() < 0.7, 'Present', 'Absent') AS status
FROM 
    (SELECT 'ST24001' AS studentID UNION ALL 
     SELECT 'ST24002' UNION ALL SELECT 'ST24003' UNION ALL 
     SELECT 'ST24004' UNION ALL SELECT 'ST24005' UNION ALL 
     SELECT 'ST24006' UNION ALL SELECT 'ST24007' UNION ALL 
     SELECT 'ST24008' UNION ALL SELECT 'ST24009' UNION ALL 
     SELECT 'ST24010' UNION ALL SELECT 'ST24011' UNION ALL 
     SELECT 'ST24012' UNION ALL SELECT 'ST24013' UNION ALL 
     SELECT 'ST24014' UNION ALL SELECT 'ST24015' UNION ALL 
     SELECT 'ST24016' UNION ALL SELECT 'ST24017' UNION ALL 
     SELECT 'ST24018' UNION ALL SELECT 'ST24019' UNION ALL 
     SELECT 'ST24020') AS students,
     
    (SELECT 0 AS n UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4) AS n,
     
    (SELECT 1 AS subjectID, 0 AS subject_offset UNION 
     SELECT 2, 1 UNION 
     SELECT 4, 2 UNION 
     SELECT 7, 3) subjects

WHERE DATE_ADD('2024-09-01', INTERVAL (n.n * 5 + subject_offset) DAY) <= '2024-11-30'
ORDER BY studentID, subjectID, class_date;

-- class 2
-- semester 1 in2024
INSERT INTO attendance (studentID, classID, subjectID, date, status)
SELECT 
    studentID, 
    2 AS classID, 
    subjectID, 
    DATE_ADD('2024-01-02', INTERVAL (n.n * 5 + s.offset) DAY) AS class_date, 
    IF(RAND() < 0.8, 'Present', 'Absent') AS status
FROM 
    (SELECT 'ST24021' AS studentID UNION ALL  SELECT 'ST24022' UNION ALL 
     SELECT 'ST24023' UNION ALL SELECT 'ST24024' UNION ALL SELECT 'ST24025' UNION ALL SELECT 'ST24026' UNION ALL 
     SELECT 'ST24027' UNION ALL SELECT 'ST24028' UNION ALL SELECT 'ST24029' UNION ALL SELECT 'ST24030' UNION ALL 
     SELECT 'ST24031' UNION ALL SELECT 'ST24032' UNION ALL SELECT 'ST24033' UNION ALL SELECT 'ST24034' UNION ALL 
     SELECT 'ST24035' ) AS students,

    (SELECT 0 AS n UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4) AS n,

    (SELECT 1 AS subjectID, 0 AS offset UNION 
     SELECT 2, 1 UNION 
     SELECT 3, 2 UNION 
     SELECT 7, 3) AS s

WHERE DATE_ADD('2024-01-02', INTERVAL (n.n * 5 + s.offset) DAY) <= '2024-04-30'
ORDER BY studentID, subjectID, class_date;


-- class 2
-- semester 2 in2024
INSERT INTO attendance (studentID, classID, subjectID, date, status)
SELECT 
    studentID, 
    2 AS classID, 
    subjectID, 
    DATE_ADD('2024-05-02', INTERVAL (n.n * 5 + s.offset) DAY) AS class_date, 
    IF(RAND() < 0.78, 'Present', 'Absent') AS status
FROM 
    (SELECT 'ST24021' AS studentID UNION ALL  SELECT 'ST24022' UNION ALL 
     SELECT 'ST24023' UNION ALL SELECT 'ST24024' UNION ALL SELECT 'ST24025' UNION ALL SELECT 'ST24026' UNION ALL 
     SELECT 'ST24027' UNION ALL SELECT 'ST24028' UNION ALL SELECT 'ST24029' UNION ALL SELECT 'ST24030' UNION ALL 
     SELECT 'ST24031' UNION ALL SELECT 'ST24032' UNION ALL SELECT 'ST24033' UNION ALL SELECT 'ST24034' UNION ALL 
     SELECT 'ST24035' ) AS students,

    (SELECT 0 AS n UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4) AS n,

    (SELECT 1 AS subjectID, 0 AS offset UNION 
     SELECT 2, 1 UNION 
     SELECT 3, 2 UNION 
     SELECT 7, 3) AS s

WHERE DATE_ADD('2024-05-02', INTERVAL (n.n * 5 + s.offset) DAY) <= '2024-07-30'
ORDER BY studentID, subjectID, class_date;

-- class 2
-- semester 3 in2024
-- Insert attendance for Class ID 1, Subject ID 1, for all students in Semester 3 (2024-09-01 to 2024-11-30)
INSERT INTO attendance (studentID, classID, subjectID, date, status)
SELECT 
    studentID, 
    2 AS classID, 
    subjectID, 
    DATE_ADD('2024-09-01', INTERVAL (n.n * 5 + subject_offset) DAY) AS class_date, 
    IF(RAND() < 0.8, 'Present', 'Absent') AS status
FROM 
     (SELECT 'ST24021' AS studentID UNION ALL  SELECT 'ST24022' UNION ALL 
     SELECT 'ST24023' UNION ALL SELECT 'ST24024' UNION ALL SELECT 'ST24025' UNION ALL SELECT 'ST24026' UNION ALL 
     SELECT 'ST24027' UNION ALL SELECT 'ST24028' UNION ALL SELECT 'ST24029' UNION ALL SELECT 'ST24030' UNION ALL 
     SELECT 'ST24031' UNION ALL SELECT 'ST24032' UNION ALL SELECT 'ST24033' UNION ALL SELECT 'ST24034' UNION ALL 
     SELECT 'ST24035' ) AS students,
     
   (SELECT 0 AS n UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4) AS n,
     
    (SELECT 1 AS subjectID, 0 AS subject_offset UNION 
     SELECT 2, 1 UNION 
     SELECT 3, 2 UNION 
     SELECT 7, 3) subjects

WHERE DATE_ADD('2024-09-01', INTERVAL (n.n * 5 + subject_offset) DAY) <= '2024-11-30'
ORDER BY studentID, subjectID, class_date;



-- class 1
-- semester 1  in2025
INSERT INTO attendance (studentID, classID, subjectID, date, status)
SELECT 
    studentID, 
    1 AS classID, 
    subjectID, 
    DATE_ADD('2025-01-02', INTERVAL (n.n * 5 + s.offset) DAY) AS class_date, 
    IF(RAND() < 0.69, 'Present', 'Absent') AS status
FROM 
    (SELECT 'ST24001' AS studentID UNION ALL SELECT 'ST24002' UNION ALL SELECT 'ST24003' UNION ALL 
     SELECT 'ST24004' UNION ALL SELECT 'ST24005' UNION ALL SELECT 'ST24006' UNION ALL SELECT 'ST24007' UNION ALL 
     SELECT 'ST24008' UNION ALL SELECT 'ST24009' UNION ALL SELECT 'ST24010' UNION ALL SELECT 'ST24011' UNION ALL 
     SELECT 'ST24012' UNION ALL SELECT 'ST24013' UNION ALL SELECT 'ST24014' UNION ALL SELECT 'ST24015' UNION ALL 
     SELECT 'ST24016' UNION ALL SELECT 'ST24017' UNION ALL SELECT 'ST24018' UNION ALL SELECT 'ST24019' UNION ALL 
     SELECT 'ST24020') AS students,

    (SELECT 0 AS n UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4) AS n,

    (SELECT 1 AS subjectID, 0 AS offset UNION 
     SELECT 2, 1 UNION 
     SELECT 4, 2 UNION 
     SELECT 7, 3) AS s

WHERE DATE_ADD('2025-01-02', INTERVAL (n.n * 5 + s.offset) DAY) <= '2025-04-22'
ORDER BY studentID, subjectID, class_date;

-- class 2
-- semester 1 in2025
INSERT INTO attendance (studentID, classID, subjectID, date, status)
SELECT 
    studentID, 
    2 AS classID, 
    subjectID, 
    DATE_ADD('2025-01-02', INTERVAL (n.n * 5 + s.offset) DAY) AS class_date, 
    IF(RAND() < 0.75, 'Present', 'Absent') AS status
FROM 
    (SELECT 'ST24021' AS studentID UNION ALL  SELECT 'ST24022' UNION ALL 
     SELECT 'ST24023' UNION ALL SELECT 'ST24024' UNION ALL SELECT 'ST24025' UNION ALL SELECT 'ST24026' UNION ALL 
     SELECT 'ST24027' UNION ALL SELECT 'ST24028' UNION ALL SELECT 'ST24029' UNION ALL SELECT 'ST24030' UNION ALL 
     SELECT 'ST24031' UNION ALL SELECT 'ST24032' UNION ALL SELECT 'ST24033' UNION ALL SELECT 'ST24034' UNION ALL 
     SELECT 'ST24035' ) AS students,

    (SELECT 0 AS n UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4) AS n,

    (SELECT 1 AS subjectID, 0 AS offset UNION 
     SELECT 2, 1 UNION 
     SELECT 3, 2 UNION 
     SELECT 7, 3) AS s

WHERE DATE_ADD('2025-01-02', INTERVAL (n.n * 5 + s.offset) DAY) <= '2025-04-22'
ORDER BY studentID, subjectID, class_date;








-- class 3
-- semester 1  in2025
INSERT INTO attendance (studentID, classID, subjectID, date, status)
SELECT 
    studentID, 
    3 AS classID, 
    subjectID, 
    DATE_ADD('2025-01-02', INTERVAL (n.n * 5 + s.offset) DAY) AS class_date, 
    IF(RAND() < 0.8, 'Present', 'Absent') AS status
FROM 
    (SELECT 'ST25001' AS studentID UNION ALL SELECT 'ST25002' UNION ALL SELECT 'ST25003' UNION ALL 
     SELECT 'ST25004' UNION ALL SELECT 'ST25005' UNION ALL SELECT 'ST25006' UNION ALL SELECT 'ST25007' UNION ALL 
     SELECT 'ST25008' UNION ALL SELECT 'ST25009' UNION ALL SELECT 'ST25010' UNION ALL SELECT 'ST25011' UNION ALL 
     SELECT 'ST25012' UNION ALL SELECT 'ST25013' UNION ALL SELECT 'ST25014' UNION ALL SELECT 'ST25015' UNION ALL 
     SELECT 'ST25016' UNION ALL SELECT 'ST25017' ) AS students,

    (SELECT 0 AS n UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4) AS n,

    (SELECT 1 AS subjectID, 0 AS offset UNION 
     SELECT 2, 1 UNION 
     SELECT 4, 2 UNION 
     SELECT 7, 3) AS s

WHERE DATE_ADD('2025-01-02', INTERVAL (n.n * 5 + s.offset) DAY) <= '2025-04-22'
ORDER BY studentID, subjectID, class_date;

-- class 4
-- semester 1 in2025
INSERT INTO attendance (studentID, classID, subjectID, date, status)
SELECT 
    studentID, 
    4 AS classID, 
    subjectID, 
    DATE_ADD('2025-01-02', INTERVAL (n.n * 5 + s.offset) DAY) AS class_date, 
    IF(RAND() < 0.8, 'Present', 'Absent') AS status
FROM 
    (SELECT 'ST25018' AS studentID UNION ALL  SELECT 'ST25019' UNION ALL 
     SELECT 'ST25020' UNION ALL SELECT 'ST25021' UNION ALL SELECT 'ST25022' UNION ALL SELECT 'ST25023' UNION ALL 
     SELECT 'ST25024' UNION ALL SELECT 'ST25025' UNION ALL SELECT 'ST25026' UNION ALL SELECT 'ST25027' UNION ALL 
     SELECT 'ST25028' UNION ALL SELECT 'ST25029' UNION ALL SELECT 'ST25030' UNION ALL SELECT 'ST25031' UNION ALL 
     SELECT 'ST25032' ) AS students,

    (SELECT 0 AS n UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4) AS n,

    (SELECT 1 AS subjectID, 0 AS offset UNION 
     SELECT 2, 1 UNION 
     SELECT 3, 2 UNION 
     SELECT 7, 3) AS s

WHERE DATE_ADD('2025-01-02', INTERVAL (n.n * 5 + s.offset) DAY) <= '2025-04-22'
ORDER BY studentID, subjectID, class_date;




INSERT INTO exam (classID, subjectID, semester)
SELECT 1 AS classID, subjectID, semester
FROM (
    SELECT 1 AS subjectID UNION ALL
    SELECT 2 UNION ALL
    SELECT 4 UNION ALL
    SELECT 7
) AS subjects,
(
    SELECT 1 AS semester UNION ALL
    SELECT 2 UNION ALL
    SELECT 3
) AS semesters;



INSERT INTO exam (classID, subjectID, semester)
SELECT 2 AS classID, subjectID, semester
FROM (
    SELECT 1 AS subjectID UNION ALL
    SELECT 2 UNION ALL
    SELECT 3 UNION ALL
    SELECT 7
) AS subjects,
(
    SELECT 1 AS semester UNION ALL
    SELECT 2 UNION ALL
    SELECT 3
) AS semesters;

UPDATE Semester_Performance
SET marks = CASE 
    WHEN studentID = 'ST24001' THEN 85
    WHEN studentID = 'ST24002' THEN 78
    WHEN studentID = 'ST24003' THEN 91
    WHEN studentID = 'ST24004' THEN 69
    WHEN studentID = 'ST24005' THEN 88
    WHEN studentID = 'ST24006' THEN 74
    WHEN studentID = 'ST24007' THEN 95
    WHEN studentID = 'ST24008' THEN 80
    WHEN studentID = 'ST24009' THEN 67
    WHEN studentID = 'ST24010' THEN 90
    WHEN studentID = 'ST24011' THEN 77
    WHEN studentID = 'ST24012' THEN 85
    WHEN studentID = 'ST24013' THEN 82
    WHEN studentID = 'ST24014' THEN 68
    WHEN studentID = 'ST24015' THEN 89
    WHEN studentID = 'ST24016' THEN 73
    WHEN studentID = 'ST24017' THEN 91
    WHEN studentID = 'ST24018' THEN 79
    WHEN studentID = 'ST24019' THEN 76
    WHEN studentID = 'ST24020' THEN 84
END
WHERE studentID IN (
    'ST24001','ST24002','ST24003','ST24004','ST24005',
    'ST24006','ST24007','ST24008','ST24009','ST24010',
    'ST24011','ST24012','ST24013','ST24014','ST24015',
    'ST24016','ST24017','ST24018','ST24019','ST24020'
)
AND classID = 1 
AND subjectID IN (1, 2, 4, 7)
AND semesterNumber IN (1, 2, 3);


UPDATE Semester_Performance
SET marks = CASE 
    WHEN studentID = 'ST24021' THEN 85
    WHEN studentID = 'ST24022' THEN 78
    WHEN studentID = 'ST24023' THEN 91
    WHEN studentID = 'ST24024' THEN 69
    WHEN studentID = 'ST24025' THEN 88
    WHEN studentID = 'ST24026' THEN 74
    WHEN studentID = 'ST24027' THEN 95
    WHEN studentID = 'ST24028' THEN 80
    WHEN studentID = 'ST24029' THEN 67
    WHEN studentID = 'ST24030' THEN 90
    WHEN studentID = 'ST24031' THEN 77
    WHEN studentID = 'ST24032' THEN 85
    WHEN studentID = 'ST24033' THEN 82
    WHEN studentID = 'ST24034' THEN 68
    WHEN studentID = 'ST24035' THEN 89
END
WHERE studentID IN (
    'ST24021', 'ST24022', 'ST24023', 'ST24024', 'ST24025',
    'ST24026', 'ST24027', 'ST24028', 'ST24029', 'ST24030',
    'ST24031', 'ST24032', 'ST24033', 'ST24034', 'ST24035'
)
AND classID = 2 
AND subjectID IN (1, 2, 3, 7)
AND semesterNumber IN (1, 2, 3);


DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    bookID INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    publicationYear INT,
    totalCopies INT NOT NULL,
	img VARCHAR(255) DEFAULT 'book.jpg',
    availableCopies INT NOT NULL,
    genrel VARCHAR(100),
    description TEXT
);

DROP TABLE IF EXISTS Library_Borrowing;
CREATE TABLE Library_Borrowing (
    borrowID INT AUTO_INCREMENT PRIMARY KEY,
    studentID VARCHAR(7) NULL,
    staffID VARCHAR(6) NULL,
    bookID INT NOT NULL,
    borrowDate DATE NOT NULL,
    returnDate DATE DEFAULT NULL,
    dueDate DATE NOT NULL,
    status ENUM('Borrowed', 'Returned', 'Overdue') DEFAULT 'Borrowed',
    CONSTRAINT LibraryBorrowing_fk_1 FOREIGN KEY (studentID) REFERENCES student(studentID) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT LibraryBorrowing_fk_2 FOREIGN KEY (staffID) REFERENCES staff(staffID) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT LibraryBorrowing_fk_3 FOREIGN KEY (bookID) REFERENCES Books(bookID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE (studentID, bookID, borrowDate),  -- Student/Staff can borrow a book only once at a time
    UNIQUE (staffID, bookID, borrowDate)     -- Teacher borrowing constraint
);

DROP TABLE IF EXISTS Library_Requests;
CREATE TABLE Library_Requests (
    requestID INT AUTO_INCREMENT PRIMARY KEY,
    studentID VARCHAR(7) NULL,
    staffID VARCHAR(6) NULL,
    bookID INT NOT NULL,
    requestDate DATE NOT NULL,
    status ENUM('Pending', 'Fulfilled', 'Rejected') DEFAULT 'Pending',
    fulfillDate DATE DEFAULT NULL,
    CONSTRAINT LibraryRequests_fk_1 FOREIGN KEY (studentID) REFERENCES student(studentID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT LibraryRequests_fk_2 FOREIGN KEY (staffID) REFERENCES staff(staffID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT LibraryRequests_fk_3 FOREIGN KEY (bookID) REFERENCES Books(bookID)
        ON DELETE CASCADE ON UPDATE CASCADE
);





