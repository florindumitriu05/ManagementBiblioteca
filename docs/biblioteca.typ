#import "@preview/codly:2.0.0" as codly
#import "@preview/codly-languages:0.1.8": codly-languages
#show: codly.lang-set_(languages: codly-languages)
#show raw.where(block: true): codly.new

#import "@preview/tiaoma:0.4.0"

#set page(paper: "a4", numbering: "1", margin: 2cm)

#show heading: set block(below: 2em, above: 3em)
#set heading(numbering: "1.a")

#set figure(supplement: [Figura ])
#show figure: set block(below: 4em)

#show link: set text(fill: blue, weight: 700)
#show link: underline

#show title: set align(center)
#show title: set block(below: 3em)

#title()[
  Proiect baze de date \
  Bibliotecă
]

#link("https://github.com/florindumitriu05/ManagementBiblioteca")

= Modelul entitate-legătură
#figure(image("figuri/bd-entities.svg"), caption: [Modelul entitate-legătură])

- categorii - Grupează cărțile pe domenii sau genuri (ex. ficțiune, știință, istorie) pentru a facilita clasificarea și căutarea în catalog.
- edituri - Stochează informațiile despre casele de editură care publică volumele (nume, țară, website), fiind legată de cărți printr-o relație unu-la-mulți.
- carti - Reprezintă entitatea centrală a catalogului bibliotecii, reținând detaliile fiecărui volum (titlu, ISBN unic, descriere, data publicării) și legătura cu categoria și editura.
- autori - Păstrează datele scriitorilor (nume, prenume, data nașterii) care creează cărțile din sistem.
- autori_carti - Tabelă de legătură (asociativă) care modelează relația many-to-many dintre autori și cărți, permițând o carte cu mai mulți autori și un autor cu mai multe cărți.
- membri - Înregistrează cititorii/abonații bibliotecii (date de contact și data înscrierii) care pot împrumuta cărți și pot publica recenzii.
- angajati - Reține personalul bibliotecii (date de contact și data angajării) care gestionează operațiunile de împrumut.
- carti_imprumutate - Evidențiază tranzacțiile de împrumut, conectând membrul, cartea și angajatul care a procesat împrumutul, împreună cu data împrumutului și termenul/data de returnare.
- recenzii - Stochează evaluările (rating între 1 și 5) și comentariile lăsate de membri pentru cărțile citite, la o anumită dată.

= Schema relațională
#figure(image("figuri/bd-er.drawio.svg"), caption: [Schema relațională])

