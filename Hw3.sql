-- Видаляємо старі таблиці, якщо вони існують
DROP TABLE IF EXISTS Groups;
DROP TABLE IF EXISTS Departments;
DROP TABLE IF EXISTS Faculties;
DROP TABLE IF EXISTS Teachers;

-- 1. Групи
CREATE TABLE Groups (
                        Id INTEGER PRIMARY KEY AUTOINCREMENT,
                        Name VARCHAR(10) NOT NULL UNIQUE CHECK (Name <> ''),
                        Rating INTEGER NOT NULL CHECK (Rating >= 0 AND Rating <= 5),
                        Year INTEGER NOT NULL CHECK (Year >= 1 AND Year <= 5)
);

-- 2. Кафедри
CREATE TABLE Departments (
                             Id INTEGER PRIMARY KEY AUTOINCREMENT,
                             Financing DECIMAL NOT NULL DEFAULT 0 CHECK (Financing >= 0),
                             Name VARCHAR(100) NOT NULL UNIQUE CHECK (Name <> '')
);

-- 3. Факультети
CREATE TABLE Faculties (
                           Id INTEGER PRIMARY KEY AUTOINCREMENT,
                           Dean TEXT NOT NULL CHECK (Dean <> ''),
                           Name VARCHAR(100) NOT NULL UNIQUE CHECK (Name <> '')
);

-- 4. Викладачі
CREATE TABLE Teachers (
                          Id INTEGER PRIMARY KEY AUTOINCREMENT,
                          EmploymentDate DATE NOT NULL CHECK (EmploymentDate >= '1990-01-01'),
                          IsAssistant INTEGER NOT NULL DEFAULT 0 CHECK (IsAssistant IN (0, 1)),
                          IsProfessor INTEGER NOT NULL DEFAULT 0 CHECK (IsProfessor IN (0, 1)),
                          Name TEXT NOT NULL CHECK (Name <> ''),
                          Position TEXT NOT NULL CHECK (Position <> ''),
                          Premium DECIMAL NOT NULL DEFAULT 0 CHECK (Premium >= 0),
                          Salary DECIMAL NOT NULL CHECK (Salary > 0),
                          Surname TEXT NOT NULL CHECK (Surname <> '')
);



-- 1. Вивести таблицю кафедр, але розташувати її поля у зворотному порядку.
SELECT Name, Financing, Id
FROM Departments;

-- 2. Вивести назви груп та їх рейтинги з новими назвами полів.
SELECT Name AS "Group Name", Rating AS "Group Rating"
FROM Groups;

-- 3. Вивести відсоток ставки до надбавки та ставки до загальної зарплати.
SELECT
    Surname,
    (Salary * 100.0 / Premium) AS "Salary to Premium %",
    (Salary * 100.0 / (Salary + Premium)) AS "Salary to Total %"
FROM Teachers;

-- 4. Вивести таблицю факультетів у вигляді одного рядка.
SELECT 'The dean of faculty ' || Name || ' is ' || Dean || '.' AS "Faculty Info"
FROM Faculties;

-- 5. Вивести прізвища професорів, ставка яких перевищує 1050.
SELECT Surname
FROM Teachers
WHERE IsProfessor = 1 AND Salary > 1050;

-- 6. Вивести назви кафедр з фінансуванням менше 11000 або більше 25000.
SELECT Name
FROM Departments
WHERE Financing < 11000 OR Financing > 25000;

-- 7. Вивести назви факультетів, окрім "Computer Science".
SELECT Name
FROM Faculties
WHERE Name <> 'Computer Science';

-- 8. Вивести прізвища та посади викладачів, які не є професорами.
SELECT Surname, Position
FROM Teachers
WHERE IsProfessor = 0;

-- 9. Вивести дані асистентів, у яких надбавка від 160 до 550.
SELECT Surname, Position, Salary, Premium
FROM Teachers
WHERE IsAssistant = 1 AND Premium BETWEEN 160 AND 550;

-- 10. Вивести прізвища та ставки асистентів.
SELECT Surname, Salary
FROM Teachers
WHERE IsAssistant = 1;

-- 11. Вивести дані викладачів, прийнятих на роботу до 01.01.2000.
SELECT Surname, Position
FROM Teachers
WHERE EmploymentDate < '2000-01-01';

-- 12. Вивести кафедри, які за алфавітом ідуть до "Software Development".
SELECT Name AS "Name of Department"
FROM Departments
WHERE Name < 'Software Development'
ORDER BY Name;

-- 13. Вивести асистентів, у яких сума ставки та надбавки не більше 1200.
SELECT Surname
FROM Teachers
WHERE IsAssistant = 1 AND (Salary + Premium) <= 1200;

-- 14. Вивести групи 5-го курсу з рейтингом від 2 до 4.
SELECT Name
FROM Groups
WHERE Year = 5 AND Rating BETWEEN 2 AND 4;

-- 15. Вивести асистентів зі ставкою менше 550 або надбавкою менше 200.
SELECT Surname
FROM Teachers
WHERE IsAssistant = 1 AND (Salary < 550 OR Premium < 200);
SELECT Surname, Position, Salary, Premium
FROM Teachers
WHERE IsAssistant = 1 AND Premium BETWEEN 160 AND 550;

-- 10. Вивести прізвища та ставки асистентів.

SELECT Surname, Salary
FROM Teachers
WHERE IsAssistant = 1;

-- 11. Вивести дані викладачів, прийнятих на роботу до 01.01.2000.
SELECT Surname, Position
FROM Teachers
WHERE EmploymentDate < '2000-01-01';

-- 12. Вивести кафедри, які за алфавітом ідуть до "Software Development".
SELECT Name AS "Name of Department"
FROM Departments
WHERE Name < 'Software Development'
ORDER BY Name;

-- 13. Вивести асистентів, у яких сума ставки та надбавки не більше 1200.
SELECT Surname
FROM Teachers
WHERE IsAssistant = 1 AND (Salary + Premium) <= 1200;

-- 14. Вивести групи 5-го курсу з рейтингом від 2 до 4.
SELECT Name
FROM Groups
WHERE Year = 5 AND Rating BETWEEN 2 AND 4;

-- 15. Вивести асистентів зі ставкою менше 550 або надбавкою менше 200.
SELECT Surname
FROM Teachers
WHERE IsAssistant = 1 AND (Salary < 550 OR Premium < 200);
