INSERT INTO Impiegati(Cognome,Nome, CodiceFiscale, Eta,Reddito,Detrazione)
VALUES
('Rossi', 'Mario', 'RSSMRA80A01H501U', 35, 1200.50, 1),
('Bianchi', 'Lucia', 'BNCLCU85B41F205X', 28, 950.00, 0),
('Verdi', 'Paolo', 'VRDPLA90C21D324Y', 42, 1800.00, 1),
('Gialli', 'Anna', 'GLLANN92E15F987Z', 30, 1100.00, 1),
('Neri', 'Carlo', 'NRCARL75G12H501T', 50, 2200.50, 0),
('Ferrari', 'Laura', 'FRRLAU88H03J678X', 26, 900.00, 0),
('Romano', 'Giuseppe', 'RMNGSP82B12K123V', 40, 1500.00, 1),
('Costa', 'Elena', 'CSTELN79C05L234W', 33, 1300.00, 1),
('Conti', 'Marco', 'CNTMRC81D10M345Y', 29, 800.00, 0),
('Marino', 'Silvia', 'MRNSLV87E22N456Z', 38, 1400.50, 1),
('Rinaldi', 'Francesca', 'RNLFNC90F30P567T', 27, 980.00, 0),
('Moretti', 'Davide', 'MRTDVD85G01Q678X', 45, 2000.00, 1),
('Galli', 'Federica', 'GLLFDC83H02R789Y', 32, 1250.00, 1),
('Martini', 'Luca', 'MRTLCU88J15S890Z', 31, 1150.00, 0),
('De Luca', 'Chiara', 'DLCCRA91K21T901U', 28, 950.00, 1),
('Barbieri', 'Alessandro', 'BRBALS80L03U012V', 39, 1350.00, 1),
('Parisi', 'Giulia', 'PRSGLI86M15V123X', 34, 1280.00, 0),
('Ricci', 'Stefano', 'RCCSTF79N12W234Y', 41, 1600.00, 1),
('Fontana', 'Sara', 'FNTSSA92P18X345Z', 25, 850.00, 0),
('Cappelli', 'Matteo', 'CPPMTO87Q25Y456T', 37, 1450.00, 1);

select*from Impiegati 

INSERT INTO Impiego (Tipo, Assunzione, IDImpiegato)
VALUES
('Full-Time', '20200115 09:00:00', 1),
('Part-Time', '20190510 14:30:00', 2),
('Full-Time', '20210320 08:45:00', 3),
('Contratto a progetto', '20180701 12:00:00', 4),
('Stage', '20220901 10:15:00', 5),
('Apprendistato', '20230212 09:30:00', 6);

select*
from Impiego

--a. Visualizzare tutti gli impiegati oltre i 29 anni; 
select*
from Impiegati
where Eta>29;


--b. Visualizzare tutti gli impiegati con un reddito di almeno 800 euro mensili;  
select*
from Impiegati
where Reddito>800;

--c. Visualizzare tutti gli impiegati che posseggono la detrazione fiscale;
select*
from Impiegati
where Detrazione=1;

--d. Visualizzare tutti gli impiegati che non posseggono la detrazione fiscale;  
select*
from Impiegati 
where Detrazione=0;

--e. Visualizzare tutti gli impiegati cui il cognome cominci con una lettera G e li visualizzi in ordine alfabetico; 
SELECT *
FROM Impiegati
WHERE Cognome LIKE 'G%'
ORDER BY Cognome ASC;

--f. Visualizzare il numero totale degli impiegati registrati nella base dati
SELECT COUNT(*) AS TotaleImpiegati
FROM Impiegati;

--g. Visualizzare il totale dei redditi mensili di tutti gli impiegati; 
SELECT SUM(Reddito) AS TotaleRedditi
FROM Impiegati;

--h. Visualizzare la media dei redditi mensili di tutti gli impiegati;
SELECT AVG(Reddito) AS MediaRedditi
FROM Impiegati;

--i. Visualizzare l’importo del reddito mensile maggiore;  
SELECT MAX(Reddito) AS RedditoMassimo
FROM Impiegati;

--j. Visualizzare l’importo del reddito mensile minore;
SELECT MIN(Reddito) AS RedditoMassimo
FROM Impiegati;

--k. Visualizzare gli impiegati assunti dall’ 01/01/2007 all’ 01/01/2008
SELECT I.*
FROM Impiegati I
JOIN Impiego Imp ON I.IDImpiegato = Imp.IDImpiegato
WHERE Imp.Assunzione BETWEEN '20200115' AND '20220901';

--l. Tramite una query parametrica che identifichi il tipo di impiego, visualizzare tutti gli impiegati che corrispondono a quel tipo di impiego;  
DECLARE @TipoImpiego NVARCHAR(25);
SET @TipoImpiego = 'Full-Time';

SELECT I.*
FROM Impiegati I
JOIN Impiego Imp ON I.IDImpiegato = Imp.IDImpiegato
WHERE Imp.Tipo = @TipoImpiego;

--m. Visualizzare l’età media dei lavoratori all’interno dell’azienda.  
SELECT AVG(Eta) AS EtaMedia
FROM Impiegati;