-- Künstler:innen
CREATE TABLE Kuenstler (
    Kuenstler_ID INTEGER PRIMARY KEY,
    Vorname TEXT,
    Nachname TEXT,
    Geburtsjahr INTEGER,
    Geburtsland TEXT,
    Todesjahr INTEGER
);

-- Kunstwerke
CREATE TABLE Kunstwerk (
    Kunstwerk_ID INTEGER PRIMARY KEY,
    Titel TEXT,
    Entstehungsjahr INTEGER,
    Technik TEXT,
    Kategorie TEXT,
    Provenienz TEXT,
    Restaurierungspflege TEXT
);

-- Zwischentabelle für M:N (Künstler ↔ Kunstwerk)
CREATE TABLE Erstellung (
    Kuenstler_ID INTEGER,
    Kunstwerk_ID INTEGER,
    PRIMARY KEY (Kuenstler_ID, Kunstwerk_ID),
    FOREIGN KEY (Kuenstler_ID) REFERENCES Kuenstler(Kuenstler_ID),
    FOREIGN KEY (Kunstwerk_ID) REFERENCES Kunstwerk(Kunstwerk_ID)
);

-- Exemplare
CREATE TABLE Exemplar (
    Exemplar_ID INTEGER PRIMARY KEY,
    Bezeichnung TEXT,
    Archivnummer TEXT,
    Regal TEXT,
    Fach TEXT,
    Zustand TEXT,
    Kunstwerk_ID INTEGER,
    FOREIGN KEY (Kunstwerk_ID) REFERENCES Kunstwerk(Kunstwerk_ID)
);

-- Institutionen
CREATE TABLE Institution (
    Institution_ID INTEGER PRIMARY KEY,
    Name TEXT,
    Adresse TEXT,
    Ansprechpartner TEXT,
    Telefonnummer TEXT,
    Email TEXT
);

-- Leihvorgänge
CREATE TABLE Leihvorgang (
    Leihvorgang_ID INTEGER PRIMARY KEY,
    Startdatum DATE,
    Rueckgabedatum DATE,
    Status TEXT,
    Exemplar_ID INTEGER,
    Institution_ID INTEGER,
    FOREIGN KEY (Exemplar_ID) REFERENCES Exemplar(Exemplar_ID),
    FOREIGN KEY (Institution_ID) REFERENCES Institution(Institution_ID)
);
-- Künstler:innen
INSERT INTO Kuenstler VALUES (1, 'Hilma', 'af Klint', 1862, 'Schweden', 1944);
INSERT INTO Kuenstler VALUES (2, 'Pablo', 'Picasso', 1881, 'Spanien', 1973);
INSERT INTO Kuenstler VALUES (3, 'Auguste', 'Rodin', 1840, 'Frankreich', 1917);

-- Kunstwerke
INSERT INTO Kunstwerk VALUES (1, 'Composition No. 3', 1917, 'Öl auf Leinwand', 'Gemälde', 'Privatsammlung', 'regelmäßige Kontrolle');
INSERT INTO Kunstwerk VALUES (2, 'Guernica', 1937, 'Öl auf Leinwand', 'Gemälde', 'Museo Reina Sofía', 'Restaurierung 2015');
INSERT INTO Kunstwerk VALUES (3, 'Der Denker', 1904, 'Bronze', 'Skulptur', 'Musée Rodin', 'Politur 2010');

-- Erstellung (Zuordnung Künstler ↔ Kunstwerk)
INSERT INTO Erstellung VALUES (1, 1); -- Hilma af Klint → Composition No. 3
INSERT INTO Erstellung VALUES (2, 2); -- Picasso → Guernica
INSERT INTO Erstellung VALUES (3, 3); -- Rodin → Der Denker

-- Exemplare
INSERT INTO Exemplar VALUES (1, 'Exemplar A', 'AR-100', 'Regal 1', 'Fach 3', 'einwandfrei', 1);
INSERT INTO Exemplar VALUES (2, 'Exemplar B', 'AR-200', 'Regal 2', 'Fach 1', 'restaurierungsbedürftig', 2);
INSERT INTO Exemplar VALUES (3, 'Exemplar C', 'AR-300', 'Regal 1', 'Fach 2', 'einwandfrei', 3);

-- Institutionen
INSERT INTO Institution VALUES (1, 'Moderna Museet', 'Stockholm, Schweden', 'Dr. Svensson', '+46-123456', 'info@moderna.se');
INSERT INTO Institution VALUES (2, 'Museo Reina Sofía', 'Madrid, Spanien', 'María López', '+34-987654', 'contacto@reinasofia.es');
INSERT INTO Institution VALUES (3, 'Louvre Museum', 'Paris, Frankreich', 'Jean Dupont', '+33-456789', 'contact@louvre.fr');

-- Leihvorgänge
INSERT INTO Leihvorgang VALUES (1, '2024-01-10', '2024-05-10', 'zurückgegeben', 1, 1);
INSERT INTO Leihvorgang VALUES (2, '2025-02-01', '2025-08-01', 'ausgeliehen', 2, 2);
INSERT INTO Leihvorgang VALUES (3, '2023-03-15', '2023-09-15', 'verzögert', 3, 3);

SELECT Vorname, Nachname
FROM Kuenstler;


SELECT Exemplar_ID, Bezeichnung, Zustand
FROM Exemplar
WHERE Zustand = 'restaurierungsbedürftig';


SELECT Institution.Name AS Institution,
       Exemplar.Bezeichnung AS Exemplar,
       Leihvorgang.Startdatum,
       Leihvorgang.Rueckgabedatum,
       Leihvorgang.Status
FROM Leihvorgang
JOIN Institution ON Leihvorgang.Institution_ID = Institution.Institution_ID
JOIN Exemplar ON Leihvorgang.Exemplar_ID = Exemplar.Exemplar_ID;




SELECT Kuenstler.Vorname || ' ' || Kuenstler.Nachname AS Kuenstler,
       Kunstwerk.Titel,
       Kunstwerk.Entstehungsjahr
FROM Erstellung
JOIN Kuenstler ON Erstellung.Kuenstler_ID = Kuenstler.Kuenstler_ID
JOIN Kunstwerk ON Erstellung.Kunstwerk_ID = Kunstwerk.Kunstwerk_ID;
