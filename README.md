# RIS Tourist – web aplikacija za turističku agenciju

Web aplikacija za turističku agenciju sa društvenim funkcijama. Korisnici mogu da pregledaju turističke pakete po kategorijama, čuvaju omiljene destinacije, ostavljaju ocene i recenzije, dodaju prijatelje i razmenjuju poruke. Aplikacija generiše i PDF izveštaje, koji se mogu poslati mejlom.

Pored web interfejsa, aplikacija ima i **REST API** koji koristi prateća Android aplikacija ([TravelAgencyApplicationAndroid](https://github.com/KatarinaBakic/TravelAgencyApplicationAndroid)).

Projekat je urađen u okviru predmeta **RIS**, 2024/2025.

## Tehnologije

- **Java 21**, **Spring Boot 3.2**, Spring MVC
- **Spring Data JPA** / Hibernate, **MySQL**
- **JSP**, JSTL, **Bootstrap**, jQuery
- **JasperReports**: PDF izveštaji
- **Spring Mail** (SMTP): slanje mejlova i izveštaja
- **Maven**, **Eclipse IDE**

## Struktura projekta

```
ris-projekat/
├── JPARisProject/      # JPA entiteti (model podataka) – Maven biblioteka
│   └── src/main/java/model/
├── RisProjectWeb/      # Spring Boot web aplikacija
│   ├── src/main/java/com/example/demo/
│   │   ├── controllers/    # MVC i REST kontroleri
│   │   ├── service/        # poslovna logika
│   │   ├── repositories/   # Spring Data JPA repozitorijumi
│   │   ├── dtos/           # objekti za prenos podataka
│   │   └── exceptions/     # sopstveni izuzeci
│   ├── src/main/resources/
│   │   ├── jasperreports/  # šabloni PDF izveštaja (.jrxml)
│   │   └── static/uploadImages/  # slike destinacija
│   └── src/main/webapp/    # JSP stranice i CSS
└── database/
    └── schema.sql      # struktura baze podataka
```

`JPARisProject` je zaseban Maven projekat sa entitetima. `RisProjectWeb` ga koristi kao zavisnost.

## Funkcionalnosti

**Korisnici**
- registracija i prijava
- korisnička stranica i izmena profila
- zaboravljena lozinka: link za reset se šalje mejlom, sa tokenom koji ima rok važenja

**Turistički paketi**
- pregled paketa po kategorijama
- detalji paketa sa slikama i lokacijom (geografska širina i dužina)
- dodavanje, izmena, brisanje i vraćanje obrisanih paketa
- dodavanje kategorija i otpremanje slika

**Društvene funkcije**
- omiljeni paketi, uz filtriranje po kategoriji
- ocene (1–5) i recenzije paketa
- prijatelji: slanje, prihvatanje i odbijanje zahteva, uklanjanje prijatelja
- poruke između korisnika: inbox, poslate poruke, odgovor, brisanje

**Izveštaji (PDF)**
- recenzije turističkih destinacija
- omiljene destinacije korisnika
- pregled svih turističkih paketa po kategorijama
- slanje izveštaja mejlom, kao PDF prilog

Podaci se ne brišu trajno, nego se označavaju kao obrisani (polje `isDeleted`).

## Model podataka

| Tabela | Opis |
|---|---|
| `users` | korisnici aplikacije |
| `categories` | kategorije turističkih paketa |
| `tourpackages` | turistički paketi, sa cenom i lokacijom |
| `tourpackageimages` | slike paketa |
| `favorites` | omiljeni paketi korisnika |
| `packagereviews` | ocene i recenzije |
| `friends` | prijateljstva i zahtevi za prijateljstvo |
| `messages` | poruke između korisnika |
| `passwordtoken` | tokeni za reset lozinke |

## Pokretanje

### Preduslovi
- Java 21
- Maven (ili Eclipse IDE sa Maven podrškom)
- MySQL 8

### 1. Baza podataka

Pokrenuti skriptu `database/schema.sql` u MySQL-u (npr. u MySQL Workbench-u: **File → Open SQL Script**, pa **Execute**). Skripta pravi bazu `risprojekat_new` i sve tabele.

### 2. Podešavanje

U fajlu `RisProjectWeb/src/main/resources/application.properties` podesiti:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/risprojekat_new
spring.datasource.username=root
spring.datasource.password=

# SMTP za slanje mejlova (Gmail: koristiti "lozinku za aplikacije")
spring.mail.username=VAS_EMAIL@gmail.com
spring.mail.password=VASA_LOZINKA_ZA_APLIKACIJE

# Folder u koji se čuvaju otpremljene slike
upload.dir=PUTANJA/DO/RisProjectWeb/src/main/resources/static/uploadImages/
```

### 3. Build i pokretanje

Prvo instalirati biblioteku sa entitetima, pa pokrenuti web aplikaciju:

```bash
cd JPARisProject
mvn install

cd ../RisProjectWeb
./mvnw spring-boot:run
```

U Eclipse-u: desni klik na `JPARisProject` → **Run As → Maven install**, zatim desni klik na `RisProjectWeb` → **Run As → Spring Boot App**.

Aplikacija je dostupna na: **http://localhost:8080/risTourist**

## REST API (za Android aplikaciju)

| Metoda | Putanja | Opis |
|---|---|---|
| POST | `/users/api/login` | prijava |
| GET | `/users/api/tourPackages` | lista turističkih paketa |
| GET | `/users/api/details/{id}` | detalji paketa |
| POST | `/users/api/updateProfile/{id}` | izmena profila |
| POST | `/users/api/forgotPassword` | zahtev za reset lozinke |
| GET | `/tours/api/favourites` | omiljeni paketi |
| GET | `/tours/api/availableDestinations` | dostupne destinacije |
| POST | `/tours/api/createNew` | novi paket |
| POST | `/tours/api/updateDestination` | izmena paketa |
| POST | `/tours/api/deletedDestination` | brisanje paketa |
| POST | `/tours/api/restoreDestination` | vraćanje obrisanog paketa |
| POST | `/reviews/api/add` | nova recenzija |
| GET | `/reviews/api/tourpackage/{tourPackageId}` | recenzije za paket |

Sve putanje počinju sa `/risTourist`, npr. `http://localhost:8080/risTourist/users/api/login`.

## Autor

**Katarina Bakić** – [github.com/KatarinaBakic](https://github.com/KatarinaBakic)
