Dipartimenti

id PK
nome



Cordi_di_laurea

id PK
nome
dipartimento_id FK



Corsi

id PK
nome
cfu
anno
corso_di_laurea_id FK

Corso_insegnante (ponte)

corso_id FK PK
insegnante_id FK PK


Insegnanti

id PK
nome
cognome
email



Appelli_esame

id PK
data_esame
corso_id FK

Iscrizioni_esame (ponte)

studente_id FK PK
appello_id FK PK
voto



Studenti

id PK
nome
cognome
matricola
email
corso_di_laurea_id FK


