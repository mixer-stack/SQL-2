DROP DATABASE IF EXISTS Academy_2
create database Academy_2
go
use Academy_2
go
DROP TABLE IF EXISTS Curators;
DROP TABLE IF EXISTS Departments;
DROP TABLE IF EXISTS Faculties;
DROP TABLE IF EXISTS Groups;
DROP TABLE IF EXISTS GroupsCurators;
DROP TABLE IF EXISTS GroupsLectures;
DROP TABLE IF EXISTS Lectures; 
DROP TABLE IF EXISTS Subjects; 
DROP TABLE IF EXISTS Teachers; 
go
create table Curators(
ID int identity(1,1) not null primary key,
Name nvarchar(max) not null check( Name <> ' '),
Surname nvarchar(max) not null check( Surname <> ' ')
)
create table Departments(
ID int identity(1,1) not null primary key,
Financing int not null check (Financing >= 0),
Name nvarchar(100) not null check (Name <> ' ') unique,
Facultyid int not null 
)
create table Faculties(
ID int identity(1,1) not null primary key,
Financing int not null check( Financing >= 0 ) DEFAULT 0,
Name nvarchar(100) not null check( Name <> ' ') unique,
)
create table Groups(
ID int identity(1,1) not null primary key,
Name nvarchar(100) not null check( Name <> ' ') unique,
Year int not null check (Year >= 1 and Year <=5),
DepartmentId int not null 
)
create table GroupsCurators(
ID int identity(1,1) not null primary key,
CuratorId int not null ,
GroupId int not null 
)
create table GroupsLectures(
ID int identity(1,1) not null primary key,
GroupId int not null ,
LectureId int not null 
)
create table Lectures(
ID int identity(1,1) not null primary key,
LectureRoom nvarchar(max) not null ,
SubjectId int not null ,
TeacherId int not null 
)
create table Subjects(
ID int identity(1,1) not null primary key,
Name nvarchar(100) not null check( name<> ' ') unique
)
create table Teachers(
ID int identity(1,1) not null primary key,
Name nvarchar(max) not null check(Name <> ' '),
Salary int not null check(Salary > 0 ),
Surname nvarchar(max) not null check(Surname <> ' ')
)
SET IDENTITY_INSERT Curators ON;
insert into Curators (ID, Name, Surname) values (1, 'Kerby', 'Albasiny');
insert into Curators (ID, Name, Surname) values (2, 'Valentia', 'Opfer');
insert into Curators (ID, Name, Surname) values (3, 'Jobye', 'Van T''Hoog');
insert into Curators (ID, Name, Surname) values (4, 'Minna', 'Riggeard');
insert into Curators (ID, Name, Surname) values (5, 'Tori', 'Davey');
insert into Curators (ID, Name, Surname) values (6, 'Rhonda', 'Folder');
insert into Curators (ID, Name, Surname) values (7, 'Cindee', 'Picopp');
insert into Curators (ID, Name, Surname) values (8, 'Salvidor', 'Vaisey');
insert into Curators (ID, Name, Surname) values (9, 'Andrea', 'Farrington');
insert into Curators (ID, Name, Surname) values (10, 'Jared', 'Bounds');
insert into Curators (ID, Name, Surname) values (11, 'Nickie', 'Breeder');
insert into Curators (ID, Name, Surname) values (12, 'Max', 'Gaskamp');
insert into Curators (ID, Name, Surname) values (13, 'Gayleen', 'Spehr');
insert into Curators (ID, Name, Surname) values (14, 'Colly', 'Hadwick');
insert into Curators (ID, Name, Surname) values (15, 'Jordanna', 'Mathelin');
insert into Curators (ID, Name, Surname) values (16, 'Nancie', 'Baroche');
insert into Curators (ID, Name, Surname) values (17, 'Fanny', 'Thornally');
insert into Curators (ID, Name, Surname) values (18, 'Blair', 'Matz');
insert into Curators (ID, Name, Surname) values (19, 'Nev', 'Caughey');
insert into Curators (ID, Name, Surname) values (20, 'Arni', 'MacNeil');
insert into Curators (ID, Name, Surname) values (21, 'Lauryn', 'Shakesbye');
insert into Curators (ID, Name, Surname) values (22, 'Kinnie', 'Colquyte');
insert into Curators (ID, Name, Surname) values (23, 'Trudi', 'Peartree');
insert into Curators (ID, Name, Surname) values (24, 'Ludovika', 'Lyste');
insert into Curators (ID, Name, Surname) values (25, 'Abby', 'Listone');
insert into Curators (ID, Name, Surname) values (26, 'Noll', 'Boxer');
insert into Curators (ID, Name, Surname) values (27, 'Noak', 'Kayzer');
insert into Curators (ID, Name, Surname) values (28, 'Jordanna', 'Huxster');
insert into Curators (ID, Name, Surname) values (29, 'Ingemar', 'Teulier');
insert into Curators (ID, Name, Surname) values (30, 'Alexei', 'Peddel');
SET IDENTITY_INSERT Curators OFF;

SET IDENTITY_INSERT Departments ON;
insert into Departments (ID, Financing, Name, FacultyId) values (1, 269, 'Voonyx', 1);
insert into Departments (ID, Financing, Name, FacultyId) values (2, 6727, 'Skajo', 2);
insert into Departments (ID, Financing, Name, FacultyId) values (3, 4019, 'Mycat', 3);
insert into Departments (ID, Financing, Name, FacultyId) values (4, 8509, 'Myworks', 4);
insert into Departments (ID, Financing, Name, FacultyId) values (5, 9277, 'JumpXS', 5);
insert into Departments (ID, Financing, Name, FacultyId) values (6, 2264, 'Ooba', 6);
insert into Departments (ID, Financing, Name, FacultyId) values (7, 6373, 'Fliptune', 7);
insert into Departments (ID, Financing, Name, FacultyId) values (8, 9647, 'Eare', 8);
insert into Departments (ID, Financing, Name, FacultyId) values (9, 2740, 'Muxo', 9);
insert into Departments (ID, Financing, Name, FacultyId) values (10, 6240, 'Twinder', 10);
insert into Departments (ID, Financing, Name, FacultyId) values (11, 6729, 'Zava', 11);
insert into Departments (ID, Financing, Name, FacultyId) values (12, 6151, 'Yamia', 12);
insert into Departments (ID, Financing, Name, FacultyId) values (13, 3831, 'Agimba', 13);
insert into Departments (ID, Financing, Name, FacultyId) values (14, 368, 'Yombu', 14);
insert into Departments (ID, Financing, Name, FacultyId) values (15, 4747, 'Abatz', 15);
insert into Departments (ID, Financing, Name, FacultyId) values (16, 775, 'Skimia', 16);
insert into Departments (ID, Financing, Name, FacultyId) values (17, 7251, 'Agivu', 17);
insert into Departments (ID, Financing, Name, FacultyId) values (18, 9675, 'Browseblab', 18);
insert into Departments (ID, Financing, Name, FacultyId) values (19, 8855, 'JumpXS', 19);
insert into Departments (ID, Financing, Name, FacultyId) values (20, 6907, 'Skippad', 20);
insert into Departments (ID, Financing, Name, FacultyId) values (21, 5050, 'Mydeo', 21);
insert into Departments (ID, Financing, Name, FacultyId) values (22, 9774, 'Oloo', 22);
insert into Departments (ID, Financing, Name, FacultyId) values (23, 3593, 'Abata', 23);
insert into Departments (ID, Financing, Name, FacultyId) values (24, 3711, 'Skyble', 24);
insert into Departments (ID, Financing, Name, FacultyId) values (25, 7621, 'Shufflester', 25);
insert into Departments (ID, Financing, Name, FacultyId) values (26, 2298, 'Yakitri', 26);
insert into Departments (ID, Financing, Name, FacultyId) values (27, 8150, 'Zoomzone', 27);
insert into Departments (ID, Financing, Name, FacultyId) values (28, 7607, 'Realbuzz', 28);
insert into Departments (ID, Financing, Name, FacultyId) values (29, 1942, 'Linklinks', 29);
insert into Departments (ID, Financing, Name, FacultyId) values (30, 7433, 'Yabox', 30);
SET IDENTITY_INSERT Departments OFF;

SET IDENTITY_INSERT Faculties ON;
insert into Faculties (ID, Financing, Name) values (1, 4098, 'Lazzy');
insert into Faculties (ID, Financing, Name) values (2, 5946, 'Ozu');
insert into Faculties (ID, Financing, Name) values (3, 3565, 'Realmix');
insert into Faculties (ID, Financing, Name) values (4, 4578, 'Wikido');
insert into Faculties (ID, Financing, Name) values (5, 8678, 'Roodel');
insert into Faculties (ID, Financing, Name) values (6, 7871, 'Realmix');
insert into Faculties (ID, Financing, Name) values (7, 3862, 'Fadeo');
insert into Faculties (ID, Financing, Name) values (8, 2281, 'Zoombox');
insert into Faculties (ID, Financing, Name) values (9, 4935, 'Edgewire');
insert into Faculties (ID, Financing, Name) values (10, 6702, 'Youtags');
insert into Faculties (ID, Financing, Name) values (11, 2239, 'Devcast');
insert into Faculties (ID, Financing, Name) values (12, 9847, 'Blogspan');
insert into Faculties (ID, Financing, Name) values (13, 4577, 'Eazzy');
insert into Faculties (ID, Financing, Name) values (14, 2275, 'Skipfire');
insert into Faculties (ID, Financing, Name) values (15, 5093, 'Bluezoom');
insert into Faculties (ID, Financing, Name) values (16, 8330, 'Zoonoodle');
insert into Faculties (ID, Financing, Name) values (17, 8554, 'Bubblebox');
insert into Faculties (ID, Financing, Name) values (18, 8700, 'Meevee');
insert into Faculties (ID, Financing, Name) values (19, 4944, 'Realcube');
insert into Faculties (ID, Financing, Name) values (20, 978, 'Rhynoodle');
insert into Faculties (ID, Financing, Name) values (21, 3396, 'Nlounge');
insert into Faculties (ID, Financing, Name) values (22, 1663, 'Voolith');
insert into Faculties (ID, Financing, Name) values (23, 2869, 'Gigazoom');
insert into Faculties (ID, Financing, Name) values (24, 7942, 'Vipe');
insert into Faculties (ID, Financing, Name) values (25, 8925, 'Voolia');
insert into Faculties (ID, Financing, Name) values (26, 7306, 'Jabbercube');
insert into Faculties (ID, Financing, Name) values (27, 5438, 'Babblestorm');
insert into Faculties (ID, Financing, Name) values (28, 3433, 'Voolia');
insert into Faculties (ID, Financing, Name) values (29, 3718, 'Trupe');
insert into Faculties (ID, Financing, Name) values (30, 9161, 'Plajo');
SET IDENTITY_INSERT Faculties OFF;

SET IDENTITY_INSERT Groups ON;
insert into Groups (ID, Name, Year, DepartmentId) values (1, 'Abata', 3, 1);
insert into Groups (ID, Name, Year, DepartmentId) values (2, 'Yodoo', 2, 2);
insert into Groups (ID, Name, Year, DepartmentId) values (3, 'Quaxo', 2, 3);
insert into Groups (ID, Name, Year, DepartmentId) values (4, 'Zazio', 3, 4);
insert into Groups (ID, Name, Year, DepartmentId) values (5, 'Vipe', 4, 5);
insert into Groups (ID, Name, Year, DepartmentId) values (6, 'Youbridge', 3, 6);
insert into Groups (ID, Name, Year, DepartmentId) values (7, 'Skajo', 1, 7);
insert into Groups (ID, Name, Year, DepartmentId) values (8, 'Kazio', 4, 8);
insert into Groups (ID, Name, Year, DepartmentId) values (9, 'Wordify', 3, 9);
insert into Groups (ID, Name, Year, DepartmentId) values (10, 'P107', 4, 10);
insert into Groups (ID, Name, Year, DepartmentId) values (11, 'Skimia', 5, 11);
insert into Groups (ID, Name, Year, DepartmentId) values (12, 'P107', 3, 12);
insert into Groups (ID, Name, Year, DepartmentId) values (13, 'Kimia', 4, 13);
insert into Groups (ID, Name, Year, DepartmentId) values (14, 'Yodel', 3, 14);
insert into Groups (ID, Name, Year, DepartmentId) values (15, 'P107', 1, 15);
insert into Groups (ID, Name, Year, DepartmentId) values (16, 'Topicblab', 4, 16);
insert into Groups (ID, Name, Year, DepartmentId) values (17, 'P107', 1, 17);
insert into Groups (ID, Name, Year, DepartmentId) values (18, 'Tagtune', 5, 18);
insert into Groups (ID, Name, Year, DepartmentId) values (19, 'Twitterworks', 3, 19);
insert into Groups (ID, Name, Year, DepartmentId) values (20, 'P107', 4, 20);
insert into Groups (ID, Name, Year, DepartmentId) values (21, 'Plajo', 5, 21);
insert into Groups (ID, Name, Year, DepartmentId) values (22, 'Meembee', 4, 22);
insert into Groups (ID, Name, Year, DepartmentId) values (23, 'Podcat', 4, 23);
insert into Groups (ID, Name, Year, DepartmentId) values (24, 'Topdrive', 5, 24);
insert into Groups (ID, Name, Year, DepartmentId) values (25, 'Tagfeed', 5, 25);
insert into Groups (ID, Name, Year, DepartmentId) values (26, 'Skimia', 1, 26);
insert into Groups (ID, Name, Year, DepartmentId) values (27, 'Realbuzz', 1, 27);
insert into Groups (ID, Name, Year, DepartmentId) values (28, 'Jabbercube', 5, 28);
insert into Groups (ID, Name, Year, DepartmentId) values (29, 'Brightdog', 5, 29);
insert into Groups (ID, Name, Year, DepartmentId) values (30, 'Topicshots', 3, 30);
SET IDENTITY_INSERT Groups OFF;

SET IDENTITY_INSERT GroupsCurators ON;
insert into GroupsCurators (ID, CuratorId, GroupId) values (1, 1, 1);
insert into GroupsCurators (ID, CuratorId, GroupId) values (2, 2, 2);
insert into GroupsCurators (ID, CuratorId, GroupId) values (3, 3, 3);
insert into GroupsCurators (ID, CuratorId, GroupId) values (4, 4, 4);
insert into GroupsCurators (ID, CuratorId, GroupId) values (5, 5, 5);
insert into GroupsCurators (ID, CuratorId, GroupId) values (6, 6, 6);
insert into GroupsCurators (ID, CuratorId, GroupId) values (7, 7, 7);
insert into GroupsCurators (ID, CuratorId, GroupId) values (8, 8, 8);
insert into GroupsCurators (ID, CuratorId, GroupId) values (9, 9, 9);
insert into GroupsCurators (ID, CuratorId, GroupId) values (10, 10, 10);
insert into GroupsCurators (ID, CuratorId, GroupId) values (11, 11, 11);
insert into GroupsCurators (ID, CuratorId, GroupId) values (12, 12, 12);
insert into GroupsCurators (ID, CuratorId, GroupId) values (13, 13, 13);
insert into GroupsCurators (ID, CuratorId, GroupId) values (14, 14, 14);
insert into GroupsCurators (ID, CuratorId, GroupId) values (15, 15, 15);
insert into GroupsCurators (ID, CuratorId, GroupId) values (16, 16, 16);
insert into GroupsCurators (ID, CuratorId, GroupId) values (17, 17, 17);
insert into GroupsCurators (ID, CuratorId, GroupId) values (18, 18, 18);
insert into GroupsCurators (ID, CuratorId, GroupId) values (19, 19, 19);
insert into GroupsCurators (ID, CuratorId, GroupId) values (20, 20, 20);
insert into GroupsCurators (ID, CuratorId, GroupId) values (21, 21, 21);
insert into GroupsCurators (ID, CuratorId, GroupId) values (22, 22, 22);
insert into GroupsCurators (ID, CuratorId, GroupId) values (23, 23, 23);
insert into GroupsCurators (ID, CuratorId, GroupId) values (24, 24, 24);
insert into GroupsCurators (ID, CuratorId, GroupId) values (25, 25, 25);
insert into GroupsCurators (ID, CuratorId, GroupId) values (26, 26, 26);
insert into GroupsCurators (ID, CuratorId, GroupId) values (27, 27, 27);
insert into GroupsCurators (ID, CuratorId, GroupId) values (28, 28, 28);
insert into GroupsCurators (ID, CuratorId, GroupId) values (29, 29, 29);
insert into GroupsCurators (ID, CuratorId, GroupId) values (30, 30, 30);
SET IDENTITY_INSERT GroupsCurators OFF;

SET IDENTITY_INSERT GroupsLectures ON;
insert into GroupsLectures (ID, GroupId, LectureId) values (1, 1, 1);
insert into GroupsLectures (ID, GroupId, LectureId) values (2, 2, 2);
insert into GroupsLectures (ID, GroupId, LectureId) values (3, 3, 3);
insert into GroupsLectures (ID, GroupId, LectureId) values (4, 4, 4);
insert into GroupsLectures (ID, GroupId, LectureId) values (5, 5, 5);
insert into GroupsLectures (ID, GroupId, LectureId) values (6, 6, 6);
insert into GroupsLectures (ID, GroupId, LectureId) values (7, 7, 7);
insert into GroupsLectures (ID, GroupId, LectureId) values (8, 8, 8);
insert into GroupsLectures (ID, GroupId, LectureId) values (9, 9, 9);
insert into GroupsLectures (ID, GroupId, LectureId) values (10, 10, 10);
insert into GroupsLectures (ID, GroupId, LectureId) values (11, 11, 11);
insert into GroupsLectures (ID, GroupId, LectureId) values (12, 12, 12);
insert into GroupsLectures (ID, GroupId, LectureId) values (13, 13, 13);
insert into GroupsLectures (ID, GroupId, LectureId) values (14, 14, 14);
insert into GroupsLectures (ID, GroupId, LectureId) values (15, 15, 15);
insert into GroupsLectures (ID, GroupId, LectureId) values (16, 16, 16);
insert into GroupsLectures (ID, GroupId, LectureId) values (17, 17, 17);
insert into GroupsLectures (ID, GroupId, LectureId) values (18, 18, 18);
insert into GroupsLectures (ID, GroupId, LectureId) values (19, 19, 19);
insert into GroupsLectures (ID, GroupId, LectureId) values (20, 20, 20);
insert into GroupsLectures (ID, GroupId, LectureId) values (21, 21, 21);
insert into GroupsLectures (ID, GroupId, LectureId) values (22, 22, 22);
insert into GroupsLectures (ID, GroupId, LectureId) values (23, 23, 23);
insert into GroupsLectures (ID, GroupId, LectureId) values (24, 24, 24);
insert into GroupsLectures (ID, GroupId, LectureId) values (25, 25, 25);
insert into GroupsLectures (ID, GroupId, LectureId) values (26, 26, 26);
insert into GroupsLectures (ID, GroupId, LectureId) values (27, 27, 27);
insert into GroupsLectures (ID, GroupId, LectureId) values (28, 28, 28);
insert into GroupsLectures (ID, GroupId, LectureId) values (29, 29, 29);
insert into GroupsLectures (ID, GroupId, LectureId) values (30, 30, 30);
SET IDENTITY_INSERT GroupsLectures OFF;

SET IDENTITY_INSERT Lectures ON;
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (1, 'Brainverse', 1, 1);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (2, 'Topiczoom', 2, 2);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (3, 'B103', 3, 3);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (4, 'Bubblebox', 4, 4);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (5, 'Babbleopia', 5, 5);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (6, 'Eare', 6, 6);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (7, 'JumpXS', 7, 7);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (8, 'Mynte', 8, 8);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (9, 'B103', 9, 9);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (10, 'Riffpath', 10, 10);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (11, 'B103', 11, 11);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (12, 'Meejo', 12, 12);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (13, 'Vinder', 13, 13);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (14, 'B103', 14, 14);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (15, 'Gabvine', 15, 15);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (16, 'Oyoyo', 16, 16);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (17, 'B103', 17, 17);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (18, 'Livefish', 18, 18);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (19, 'Livetube', 19, 19);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (20, 'Rhyzio', 20, 20);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (21, 'Kimia', 21, 21);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (22, 'Pixonyx', 22, 22);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (23, 'Fliptune', 23, 23);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (24, 'Npath', 24, 24);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (25, 'Blogpad', 25, 25);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (26, 'Plajo', 26, 26);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (27, 'JumpXS', 27, 27);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (28, 'Youopia', 28, 28);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (29, 'Omba', 29, 29);
insert into Lectures (ID, LectureRoom, SubjectId, TeacherId) values (30, 'Quinu', 30, 30);
SET IDENTITY_INSERT Lectures OFF;

SET IDENTITY_INSERT Subjects ON;
insert into Subjects (ID, Name) values (1, 'Fivespan');
insert into Subjects (ID, Name) values (2, 'Tagtune');
insert into Subjects (ID, Name) values (3, 'Wordtune');
insert into Subjects (ID, Name) values (4, 'Dazzlesphere');
insert into Subjects (ID, Name) values (5, 'Feedmix');
insert into Subjects (ID, Name) values (6, 'Zoomlounge');
insert into Subjects (ID, Name) values (7, 'Wordtune');
insert into Subjects (ID, Name) values (8, 'Topicware');
insert into Subjects (ID, Name) values (9, 'Centidel');
insert into Subjects (ID, Name) values (10, 'Riffpath');
insert into Subjects (ID, Name) values (11, 'Zoomzone');
insert into Subjects (ID, Name) values (12, 'Fliptune');
insert into Subjects (ID, Name) values (13, 'Myworks');
insert into Subjects (ID, Name) values (14, 'Livefish');
insert into Subjects (ID, Name) values (15, 'Zoomzone');
insert into Subjects (ID, Name) values (16, 'Camido');
insert into Subjects (ID, Name) values (17, 'Zoonoodle');
insert into Subjects (ID, Name) values (18, 'Zava');
insert into Subjects (ID, Name) values (19, 'Jatri');
insert into Subjects (ID, Name) values (20, 'Fadeo');
insert into Subjects (ID, Name) values (21, 'Cogibox');
insert into Subjects (ID, Name) values (22, 'Oozz');
insert into Subjects (ID, Name) values (23, 'Trudeo');
insert into Subjects (ID, Name) values (24, 'Buzzbean');
insert into Subjects (ID, Name) values (25, 'Izio');
insert into Subjects (ID, Name) values (26, 'Topicblab');
insert into Subjects (ID, Name) values (27, 'Twitternation');
insert into Subjects (ID, Name) values (28, 'Tagfeed');
insert into Subjects (ID, Name) values (29, 'Twiyo');
insert into Subjects (ID, Name) values (30, 'BlogXS');
SET IDENTITY_INSERT Subjects OFF;

SET IDENTITY_INSERT Teachers ON;
insert into Teachers (ID, Name, Salary, Surname) values (1, 'Allister', 31, 'P107');
insert into Teachers (ID, Name, Salary, Surname) values (2, 'Herc', 972, 'Want');
insert into Teachers (ID, Name, Salary, Surname) values (3, 'Morly', 8, 'P107');
insert into Teachers (ID, Name, Salary, Surname) values (4, 'Erma', 81, 'P107');
insert into Teachers (ID, Name, Salary, Surname) values (5, 'Samantha', 138, 'Adams');
insert into Teachers (ID, Name, Salary, Surname) values (6, 'Murry', 630, 'Astie');
insert into Teachers (ID, Name, Salary, Surname) values (7, 'Booth', 67, 'P107');
insert into Teachers (ID, Name, Salary, Surname) values (8, 'Ebony', 353, 'Lunk');
insert into Teachers (ID, Name, Salary, Surname) values (9, 'Carrie', 400, 'Kyllford');
insert into Teachers (ID, Name, Salary, Surname) values (10, 'Sioux', 267, 'Bickardike');
insert into Teachers (ID, Name, Salary, Surname) values (11, 'Gerald', 509, 'Trusdale');
insert into Teachers (ID, Name, Salary, Surname) values (12, 'Chaim', 694, 'Curwen');
insert into Teachers (ID, Name, Salary, Surname) values (13, 'Clair', 192, 'Mateus');
insert into Teachers (ID, Name, Salary, Surname) values (14, 'Bengt', 277, 'Mollen');
insert into Teachers (ID, Name, Salary, Surname) values (15, 'Philippine', 404, 'Trevna');
insert into Teachers (ID, Name, Salary, Surname) values (16, 'Jodi', 926, 'Bole');
insert into Teachers (ID, Name, Salary, Surname) values (17, 'Calhoun', 147, 'Caldera');
insert into Teachers (ID, Name, Salary, Surname) values (18, 'Tomi', 150, 'Wilcher');
insert into Teachers (ID, Name, Salary, Surname) values (19, 'Garnette', 326, 'Ridett');
insert into Teachers (ID, Name, Salary, Surname) values (20, 'Stevy', 283, 'Lotherington');
insert into Teachers (ID, Name, Salary, Surname) values (21, 'Angelita', 632, 'Rudolph');
insert into Teachers (ID, Name, Salary, Surname) values (22, 'Claudius', 957, 'Messager');
insert into Teachers (ID, Name, Salary, Surname) values (23, 'Tobie', 321, 'Daen');
insert into Teachers (ID, Name, Salary, Surname) values (24, 'Annmaria', 504, 'Aukland');
insert into Teachers (ID, Name, Salary, Surname) values (25, 'Kacey', 818, 'Pregal');
insert into Teachers (ID, Name, Salary, Surname) values (26, 'Jackie', 17, 'Paulon');
insert into Teachers (ID, Name, Salary, Surname) values (27, 'Janina', 15, 'Linzee');
insert into Teachers (ID, Name, Salary, Surname) values (28, 'Marni', 56, 'Schmidt');
insert into Teachers (ID, Name, Salary, Surname) values (29, 'Tait', 796, 'Sharpous');
insert into Teachers (ID, Name, Salary, Surname) values (30, 'Alanah', 968, 'Becconsall');
SET IDENTITY_INSERT Teachers OFF;

--1
SELECT 
    Teachers.Surname AS TeacherSurname,
    Teachers.Name AS TeacherName,
    Groups.Name AS GroupName,
    Groups.Year AS GroupYear
FROM Teachers
CROSS JOIN Groups;
--2
SELECT 
    F.Name AS FacultyName
FROM Faculties AS F
JOIN Departments AS D
    ON F.Id = D.FacultyId
GROUP BY F.Name, F.Financing
HAVING SUM(D.Financing) > F.Financing;
--3
SELECT C.Surname AS SurNames, G.Name AS GroupNames
FROM Curators AS C
JOIN GroupsCurators AS GC
    ON C.ID = GC.CuratorId
JOIN Groups AS G
    ON G.ID = GC.GroupId;
--4
SELECT  DISTINCT  T.Surname
FROM Teachers as T
JOIN Lectures as L
on T.ID = L.TeacherId
JOIN GroupsLectures as GL
on L.ID = GL.LectureId
JOIN Groups as G
on GL.GroupId = G.ID
WHERE G.Name = 'P107';
--5
SELECT 
    T.Surname AS TeacherSurname,
    F.Name AS FacultyName
FROM Teachers AS T
JOIN Lectures AS L
    ON T.ID = L.TeacherId
JOIN GroupsLectures AS GL
    ON L.ID = GL.LectureId
JOIN Groups AS G
    ON GL.GroupId = G.ID
JOIN Departments AS D
    ON G.DepartmentId = D.ID
JOIN Faculties AS F
    ON D.FacultyId = F.ID
--6
SELECT 
    D.Name AS DepartmentName,
    G.Name AS GroupName
FROM Departments AS D
JOIN Groups AS G
    ON D.Id = G.DepartmentId;
--7
SELECT DISTINCT 
    S.Name AS SubjectName
FROM Subjects AS S
JOIN Lectures AS L
    ON S.Id = L.SubjectId
JOIN Teachers AS T
    ON L.TeacherId = T.Id
WHERE T.Name = 'Samantha' AND T.Surname = 'Adams';
--8
SELECT DISTINCT D.Name AS DepartmentName
FROM Subjects AS S
JOIN Lectures AS L
    ON S.ID = L.SubjectId
JOIN GroupsLectures AS GL
    ON L.ID = GL.LectureId
JOIN Groups AS G
    ON GL.GroupId = G.ID
JOIN Departments AS D
    ON G.DepartmentId = D.ID
WHERE S.Name = 'Fivespan'
--9
SELECT G.Name AS GroupName
FROM Groups AS G
JOIN Departments AS D
    ON G.DepartmentId = D.ID
JOIN Faculties AS F
    ON D.FacultyId = F.ID
WHERE F.Name = 'Eazzy';
--10
SELECT G.Name AS GroupName, F.Name AS FacultyName
FROM Groups AS G
JOIN Departments AS D
    ON G.DepartmentId = D.ID
JOIN Faculties AS F
    ON D.FacultyId = F.ID
WHERE G.Year = 5;
--11
SELECT 
    T.Surname AS TeacherSurname,
    S.Name AS SubjectName,
    G.Name AS GroupName
FROM Teachers AS T
JOIN Lectures AS L
    ON T.ID = L.TeacherId
JOIN Subjects AS S
    ON L.SubjectId = S.ID
JOIN GroupsLectures AS GL
    ON L.ID = GL.LectureId
JOIN Groups AS G
    ON GL.GroupId = G.ID
WHERE L.LectureRoom = 'B103';