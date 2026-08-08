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