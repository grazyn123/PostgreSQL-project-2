CREATE TABLE cars (
     car_id SERIAL PRIMARY KEY,
	 brand VARCHAR(50) NOT NULL,
	 model VARCHAR(50) NOT NULL,
	 year_of_production INT,
	 registration_number VARCHAR(30) UNIQUE NOT NULL,
	 status VARCHAR(20) NOT NULL,
	 how_much NUMERIC(30)


);

CREATE TABLE customers (
      customers_id SERIAL PRIMARY KEY,
	  first_name VARCHAR(30) NOT NULL,
	  surname VARCHAR(30) NOT NULL,
	  email VARCHAR(100) NOT NULL,
	  phone VARCHAR(25) NOT NULL,
	  driving_licene_number VARCHAR(50) NOT NULL

  
);

CREATE TABLE reservation(
       reservation_id SERIAL PRIMARY KEY,
	   customers_id INT NOT NULL,
	   car_id INT NOT NULL,
	   start_date DATE NOT NULL,
	   end_date DATE NOT NULL
	   
	   FOREIGN KEY (customer)
	     REFERENCES customers(customers_id),
		 
		 FOREIGN KEY (car_id)
		   REFERENCES cars(car_id)
	   
 

);

#na razie dodam pare informacji do tych dabel

INSERT INTO cars
(car_id, brand, model, year_of_production, registration_number, status, how_much)
VALUES
   (1, 'Toyota', 'Corolla', 2021, 'WA12345', 'available', '180 PLN/day'),
   (2, 'Volkswagen', 'Passat', 2020, 'KR54321', 'available', '220 PLN/day'),
   (3, 'BMW', 'X3', 2022, 'GD98765', 'rented', '350 PLN/day'),
   (4, 'Audi', 'A4', 2021, 'PO24680', 'available', '300 PLN/day'),
   (5, 'Ford', 'Focus', 2019, 'LU13579', 'service', '160 PLN/day'),
   (6, 'Skoda', 'Octavia', 2022, 'WR11223', 'rented', '210 PLN/day'),
   (7, 'Mercedes', 'C200', 2023, 'DW77889', 'available', '400 PLN/day');
   
   
   INSERT INTO customers
(first_name, surname, email, phone, driving_licene_number)
VALUES
   ('Adam', 'Kowalski', 'adam.kowalski@gmail.com', '501234567', 'DL100001'),
   ('Kamil', 'Nowak', 'kamil.nowak@gmail.com', '502345678', 'DL100002'),
   ('Anna', 'Wiśniewska', 'anna.wisniewska@gmail.com', '503456789', 'DL100003'),
   ('Michał', 'Wójcik', 'michal.wojcik@gmail.com', '504567890', 'DL100004'),
   ('Julia', 'Kamińska', 'julia.kaminska@gmail.com', '505678901', 'DL100005'),
   ('Piotr', 'Lewandowski', 'piotr.lewandowski@gmail.com', '506789012', 'DL100006'),
   ('Natalia', 'Zielińska', 'natalia.zielinska@gmail.com', '507890123', 'DL100007');

INSERT INTO cars
(car_id, brand, model, year_of_production, registration_number, status, how_much)
VALUES
   (1, 'Toyota', 'Corolla', 2021, 'EZD 12345', 'available', '180 PLN/day'),
   (2, 'Volkswagen', 'Passat', 2020, 'EZD 23456', 'available', '220 PLN/day'),
   (3, 'BMW', 'X3', 2022, 'EZD 34567', 'rented', '350 PLN/day'),
   (4, 'Audi', 'A4', 2021, 'EZD 45678', 'available', '300 PLN/day'),
   (5, 'Ford', 'Focus', 2019, 'EZD 56789', 'service', '160 PLN/day'),
   (6, 'Skoda', 'Octavia', 2022, 'EZD 67890', 'rented', '210 PLN/day'),
   (7, 'Mercedes', 'C200', 2023, 'EZD 78901', 'available', '400 PLN/day');
   
  #Klient pyta się o niemieckie samochody
  
  SELECT *
  FROM cars
  WHERE brand IN ('Volkswagen', 'BMW', 'Audi'. 'Mercedes')
  AND status = 'available';
  
  
  #W Python zapytanie do klienta jakie konkretne auto chce
   import psycopg
   
   brand = input( "Jakiej marki poszukujesz? ")
   model = input( "Jaki model?")
   max_price = float(input("Jaka maksymalna cena za 1 dzien(czyli do północy danego dnia?"))
   
   with psycopg.connect(
   host= "localhost",
   dbname = "car_rental",
   user = "postgres",
   password = "twoje_haslo"
   )as conn:
   
    with conn.cursor() as cursor:
	
	    cursor.execute(
            "
            SELECT brand, model, year_of_production, registration_number, how_much
            FROM cars
            WHERE brand = %s
            AND model = %s
            AND how_much <= %s
            AND status = 'available'
            ",
            (brand, model, max_price)
	  
	   
	   )
	   
	cars = cursor.fetchall()
	
	
	if cars:
	  print("Znaleziono samochod:")
	  
	  for car in cars
	     print(car)
		 
	
	else:
	  print("brak samochodow")
	  
	  
#dodam kolejne tabelki do tej bazy aby byla bardziej rozlegla

   CREATE TABLE branches (
       branch_id SERIAL PRIMARY KEY,
	   branch_name VARCHAR(50) NOT  NULL,
       city VARCHAR(50) NOT NULL,
       address VARCHAR(100) NOT NULL,
       phone VARCHAR(25)
   
   
   
  );  
  
  
   CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    branch_id INT NOT NULL,
    first_name VARCHAR(30) NOT NULL,
    surname VARCHAR(30) NOT NULL,
    salary NUMERIC(10,2),

    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);  

   CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    reservation_id INT NOT NULL,
    amount NUMERIC(10,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,

    FOREIGN KEY (reservation_id)
        REFERENCES reservation(reservation_id)
);


CREATE TABLE demages (
    damage_id SERIAL PRIMARY KEY,
    car_id INT NOT NULL,
    reservation_id INT,
    description VARCHAR(200) NOT NULL,
    repair_cost NUMERIC(10,2),
    reported_date DATE NOT NULL,
    status VARCHAR(30),

    FOREIGN KEY (car_id)
        REFERENCES cars(car_id),

    FOREIGN KEY (reservation_id)
        REFERENCES reservation(reservation_id)
);


#dodam pare rekordow do poszczegolnych tabel

     INSERT INTO reservation
        (customers_id, car_id, start_date, end_date) VALUES

        (1, 2, '2026-08-10', '2026-08-13'),

        (2, 4, '2026-08-12', '2026-08-16'),

        (3, 3, '2026-08-15', '2026-08-20'),

        (4, 7, '2026-08-18', '2026-08-22'),

        (5, 1, '2026-08-21', '2026-08-24'),

        (6, 6, '2026-08-25', '2026-08-30'),

        (7, 5, '2026-09-01', '2026-09-04');

                              

Do branches możesz dać kilka oddziałów z okolicy:

INSERT INTO branches
(branch_name, city, address, phone)
VALUES
('Car Rental Zduńska Wola', 'Zduńska Wola', 'ul. Łaska 15', '438231001'),
('Car Rental Sieradz', 'Sieradz', 'ul. Jana Pawła II 20', '438221002'),
('Car Rental Łask', 'Łask', 'ul. Warszawska 8', '436761003'),
('Car Rental Łódź', 'Łódź', 'ul. Piotrkowska 120', '426321004');

Do employees:

INSERT INTO employees
(branch_id, first_name, surname, salary)
VALUES
(1, 'Tomasz', 'Kowalczyk', 5200.00),
(1, 'Karolina', 'Mazur', 4900.00),
(2, 'Paweł', 'Dąbrowski', 5100.00),
(2, 'Monika', 'Król', 4800.00),
(3, 'Jakub', 'Kaczmarek', 5000.00),
(4, 'Aleksandra', 'Pawlak', 5500.00);

Tutaj:

branch_id = 1 → Zduńska Wola
branch_id = 2 → Sieradz
branch_id = 3 → Łask
branch_id = 4 → Łódź

Do payments:

INSERT INTO payments
(reservation_id, amount, payment_method, payment_date, status)
VALUES
(1, 660.00, 'card', '2026-08-10', 'paid'),
(2, 1200.00, 'card', '2026-08-12', 'paid'),
(3, 1750.00, 'cash', '2026-08-15', 'paid'),
(4, 1600.00, 'transfer', '2026-08-18', 'paid'),
(5, 540.00, 'card', '2026-08-21', 'paid'),
(6, 1050.00, 'transfer', '2026-08-25', 'pending'),
(7, 480.00, 'cash', '2026-09-01', 'pending');

I do Twojej tabeli renevue:

    INSERT INTO reservation
        (customers_id, car_id, start_date, end_date) VALUES

        (1, 2, '2026-07-10', '2026-08-09'),

        (2, 4, '2026-07-12', '2026-07-26'),

        (3, 3, '2026-08-15', '2026-08-20'),

        (4, 7, '2026-08-18', '2026-08-22'),

        (5, 1, '2026-08-21', '2026-08-24'),

        (6, 6, '2026-08-25', '2026-08-30'),

        (7, 5, '2026-09-01', '2026-09-04');
		
		
		
  INSERT INTO branches
        (branch_name, city, address, phone) VALUES

        ('Car Rental Zduńska Wola', 'Zduńska Wola', 'ul. Łaska 15', '438231001'),

        ('Car Rental Sieradz', 'Sieradz', 'ul. Jana Pawła II 20', '438221002'),

        ('Car Rental Łask', 'Łask', 'ul. Warszawska 8', '436761003'),

        ('Car Rental Łódź', 'Łódź', 'ul. Piotrkowska 120', '426321004');
		
		
		

    INSERT INTO employees
        (branch_id, first_name, surname, salary) VALUES

        (1, 'Tomasz', 'Kowalczyk', 5200.00),

        (1, 'Karolina', 'Mazur', 4900.00),

        (2, 'Paweł', 'Dąbrowski', 5100.00),

        (2, 'Monika', 'Król', 4800.00),

        (3, 'Jakub', 'Kaczmarek', 5000.00),

        (4, 'Aleksandra', 'Pawlak', 5500.00);
		
	
	
	
	
	INSERT INTO payments
        (reservation_id, amount, payment_method, payment_date, status) VALUES

        (1, 660.00, 'card', '2026-08-10', 'paid'),

        (2, 1200.00, 'card', '2026-08-12', 'paid'),

        (3, 1750.00, 'cash', '2026-08-15', 'paid'),

        (4, 1600.00, 'transfer', '2026-08-18', 'paid'),

        (5, 540.00, 'card', '2026-08-21', 'paid'),

        (6, 1050.00, 'transfer', '2026-08-25', 'pending'),

        (7, 480.00, 'cash', '2026-09-01', 'pending');
		 
		 
		 
	
	
	INSERT INTO renevue
        (car_id, reservation_id, description, repair_cost, reported_date, status) VALUES

        (2, 1, 'Zarysowanie przedniego zderzaka', 450.00, '2026-08-13', 'repaired'),

        (4, 2, 'Uszkodzone prawe lusterko', 700.00, '2026-08-16', 'repaired'),

        (3, 3, 'Wgniecenie lewych drzwi', 1200.00, '2026-08-20', 'waiting'),

        (7, 4, 'Zarysowana felga', 350.00, '2026-08-22', 'repaired'),

        (5, 7, 'Pęknięcie przedniej szyby', 900.00, '2026-09-04', 'reported');
		
		
		
#teraz typowe zapytania 

  #klienci z rezerwacja/ Ci, którzy ja opuscili nie dawno
  
     SELECT customers.first_name,
       customers.surname,
	   customers.email
       reservation.start_date,
       reservation.end_date
     FROM customers
	 JOIN reservation
	 JOIN reservation
     ON customers.customers_id = reservation.customers_id;
	 WHERE reservation.end._date >= CURRENT_DATE - INTERVAL '30 days'
	 AND reservation.end_date < CURRENT_DATE;
	 
	 #tutaj postawnowiłem zmordernizować tabele rezerwacje, aby dodać klientow,
	 ktorzy nie dawno opuscili firme, aby wyslac im email, czy nie chca powrocic,
	 
	 
	 SELECT customers.first_name,
       customers.surname,
       reservation.start_date,
       reservation.end_date
     FROM customers
     JOIN reservation
     WHERE reservation.end_date >= CURRENT_DATE - INTERVAL '30 days'
     AND reservation.end_date < CURRENT_DATE;
     
	 #Python kod,
	 
	 import psycopg
	 
	 with psycopg.connect(
	    host = "localhost",
		dbname = "car_rental",
		user = "postgres",
		password= "twoje_haslo"

	
	 ) as conn:
	 
	  with conn.cursor() as cursor:
	  
	  
	   cursor.execute("
            SELECT customers.first_name,
                   customers.email
            FROM customers
            JOIN reservation
            ON customers.customers_id = reservation.customers_id
            WHERE reservation.end_date >= CURRENT_DATE - INTERVAL '30 days'
            AND reservation.end_date < CURRENT_DATE
        ")
		
		
		customers = cursor.fetchall()
	for first_name, email in customers:
	
	message = EmailMessage()
	
	message["subject"] = "Klienci wróc do naszej wypozyczalni po promocje"
	message["FROM"] = "michal.wojcik@gmail.com"
	message["To"] = email
	
	 message.set_content(
	     
	     f"
         Cześć {first_name}!

         Dziękujemy za skorzystanie z naszej wypożyczalni samochodów.
         Mamy nadzieję, że byłeś zadowolony, dołącz ponownie.
         Zapraszamy ponownie!

         Pozdrawiamy,
         Car Rental Zduńska Wola"
	    
	    )
		
		
		with smtplib.SMTP_SSL
	        with smtplib.SMTP_SSL("smtp.gmail.com", 465) as smtp:

        smtp.login(
            "tomasz.jaworski3@interia.pl",
            "Zabezpieczenie 123"
        )

        smtp.send_message(message)

    print(f"Wysłano email do: {email}")
	
	
	
	
	
	
	
	#sprawdzam kto jakie ma auto z klientów
	
	 SELECT customers.first_name,
       customers.surname,
       cars.brand,
       cars.model
    FROM reservation
    JOIN customers
    ON reservation.customers_id = customers.customers_id
    JOIN cars
     ON reservation.car_id = cars.car_id;
