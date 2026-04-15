CREATE DATABASE person_management;
USE person_management;

CREATE TABLE Persons (
    personId INT NOT NULL PRIMARY KEY,
    lastName VARCHAR(255) NOT NULL,
    firstName VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    address VARCHAR(255),
    city VARCHAR(255)
);

CREATE TABLE hobbies (
    id INT PRIMARY KEY,
    name VARCHAR(100) CHECK (LENGTH(name) > 4),
    personId INT,
    CONSTRAINT FK_PersonHobby 
    FOREIGN KEY (personId) REFERENCES Persons(personId)
);