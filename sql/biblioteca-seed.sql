INSERT INTO categorii (nume, descriere) VALUES
('Fantasy', 'Lumi magice și creaturi fantastice'),
('Science Fiction', 'Tehnologie avansată și explorare spațială'),
('Istorie', 'Evenimente care au schimbat lumea'),
('Mystery', 'Cazuri de rezolvat și suspans'),
('Romance', 'Poveste de dragoste și emoție');

INSERT INTO edituri (nume, tara, website) VALUES
('HarperCollins', 'Regatul Unit', 'https://www.harpercollins.com'),
('Ace Books', 'SUA', 'https://www.penguinrandomhouse.com'),
('Bantam Books', 'SUA', 'https://www.penguinrandomhouse.com'),
('Penguin Classics', 'Regatul Unit', 'https://www.penguin.co.uk');

INSERT INTO autori (nume, prenume, an_nastere) VALUES
('Tolkien', 'J.R.R.', '1892-01-03'),
('Herbert', 'Frank', '1920-10-08'),
('Hawking', 'Stephen', '1942-01-08'),
('Doyle', 'Arthur Conan', '1859-05-22'),
('Austen', 'Jane', '1775-12-16');

INSERT INTO carti (id_categorie, id_editura, titlu, isbn, descriere, an_publicare) VALUES
(1, 1, 'Hobbitul', '9780007120712', 'O aventură cu hobbiți', '1937-09-21'),
(2, 2, 'Dune', '9780441172719', 'Conflictul pentru controlul condimentelor', '1965-08-01'),
(3, 3, 'Scurtă istorie a timpului', '9780553380169', 'Fizica cosmică explicasă', '1988-04-01'),
(4, 4, 'Sherlock Holmes', '9780141036213', 'Adevăr și deducție', '1892-10-01'),
(5, 4, 'Orgolios și prejudecată', '9780141436790', 'O poveste clasică de dragoste', '1813-01-28');

INSERT INTO autori_carti (id_autor, id_carte) VALUES
(1, 1), -- Tolkien -> Hobbitul
(2, 2), -- Herbert -> Dune
(3, 3), -- Hawking -> Scurta istorie...
(4, 4), -- Doyle -> Sherlock Holmes
(5, 5); -- Austen -> Orgolios...

INSERT INTO membri (nume, prenume, email, nr_telefon) VALUES
('Popescu', 'Ion', 'ion.popescu@email.com', '0722123456'),
('Ionescu', 'Maria', 'maria.ionescu@email.com', '0733987654'),
('Radu', 'Andrei', 'andrei.radu@email.com', '0744555666');

INSERT INTO angajati (nume, prenume, email, nr_telefon) VALUES
('Popa', 'Andrei', 'andrei.popa@biblioteca.ro', '0755111222'),
('Stoica', 'Elena', 'elena.stoica@biblioteca.ro', '0755334455');

INSERT INTO carti_imprumutate (id_membru, id_carte, id_angajat, data_imprumut, data_returnare) VALUES
(1, 1, 1, '2024-01-10', '2024-01-20'),
(2, 4, 1, '2024-02-01', '2024-02-15'),
(3, 2, 2, '2024-02-05', '2024-02-20'),
(1, 5, 1, '2024-03-01', '2024-03-10');

INSERT INTO recenzii (id_membru, id_carte, rating, comentariu, data_recenzie) VALUES
(1, 1, 5, 'Foarte captivant de la început până la sfârșit.', '2024-01-21'),
(2, 4, 5, 'Investigații clasice și deducții excelente.', '2024-02-16'),
(3, 2, 4, 'Univers bogat, dar primele capitole cer răbdare.', '2024-02-21'),
(1, 5, 4, 'Dialoguri reușite și atmosferă de epocă.', '2024-03-11');
