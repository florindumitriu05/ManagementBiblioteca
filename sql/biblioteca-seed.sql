-- 1. SEED CATEGORIES (No dependencies)
INSERT INTO categorii (nume, descriere) VALUES
('Fantasy', 'Lumi magice și creaturi fantastice'),
('Science Fiction', 'Tehnologie avansată și explorare spațială'),
('Istorie', 'Evenimente care au schimbat lumea'),
('Mystery', 'Cazuri de rezolvat și suspans'),
('Romance', 'Poveste de dragoste și emoție');

-- 2. SEED AUTHORS (No dependencies)
INSERT INTO autori (nume, prenume, an_nastere) VALUES
('Tolkien', 'J.R.R.', '1892-01-03'),
('Herbert', 'Frank', '1920-10-08'),
('Hawking', 'Stephen', '1942-01-08'),
('Doyle', 'Arthur Conan', '1859-05-22'),
('Austen', 'Jane', '1775-12-16');

-- 3. SEED BOOKS (Depends on categorii)
-- Note: I am assuming IDs 1 to 5 based on the order above
INSERT INTO carti (id_categorie, titlu, isbn, descriere, an_publicare) VALUES
(1, 'Hobbitul', '9780007120712', 'O aventură cu hobbiți', '1937-09-21'),
(2, 'Dune', '9780441172719', 'Conflictul pentru controlul condimentelor', '1965-08-01'),
(3, 'Scurtă istorie a timpului', '9780553380169', 'Fizica cosmică explicasă', '1988-04-01'),
(4, 'Sherlock Holmes', '9780141036213', 'Adevăr și deducție', '1892-10-01'),
(5, 'Orgolios și prejudecată', '9780141436790', 'O poveste clasică de dragoste', '1813-01-28');

-- 4. SEED AUTHORS_CARTI (Depends on autori and carti)
INSERT INTO autori_carti (id_autor, id_carte) VALUES
(1, 1), -- Tolkien -> Hobbitul
(2, 2), -- Herbert -> Dune
(3, 3), -- Hawking -> Scurta istorie...
(4, 4), -- Doyle -> Sherlock Holmes
(5, 5); -- Austen -> Orgolios...

-- 5. SEED MEMBRI (No dependencies)
INSERT INTO membri (nume, prenume, email, nr_telefon) VALUES
('Popescu', 'Ion', 'ion.popescu@email.com', '0722123456'),
('Ionescu', 'Maria', 'maria.ionescu@email.com', '0733987654'),
('Radu', 'Andrei', 'andrei.radu@email.com', '0744555666');

-- 6. SEED ANGAJATI (No dependencies)
INSERT INTO angajati (nume, prenume, email, nr_telefon) VALUES
('Popa', 'Andrei', 'andrei.popa@biblioteca.ro', '0755111222'),
('Stoica', 'Elena', 'elena.stoica@biblioteca.ro', '0755334455');

-- 7. SEED CARTI_IMPRUMUTATE (Depends on membri, carti, angajati)
INSERT INTO carti_imprumutate (id_membru, id_carte, id_angajat, data_imprumut, data_returnare) VALUES
(1, 1, 1, '2024-01-10', '2024-01-20'),
(2, 4, 1, '2024-02-01', '2024-02-15'),
(3, 2, 2, '2024-02-05', '2024-02-20'),
(1, 5, 1, '2024-03-01', '2024-03-10');

