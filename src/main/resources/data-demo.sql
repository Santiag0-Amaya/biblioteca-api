MERGE INTO book (title, author, isbn, publication_date, total_stock, available_stock, deleted)
    KEY (isbn)
    VALUES ('Cien anos de soledad', 'Gabriel Garcia Marquez', '9788437604947', 1967, 5, 5, false);

MERGE INTO book (title, author, isbn, publication_date, total_stock, available_stock, deleted)
    KEY (isbn)
    VALUES ('El Quijote', 'Miguel de Cervantes', '9788420412146', 1605, 3, 3, false);

MERGE INTO book (title, author, isbn, publication_date, total_stock, available_stock, deleted)
    KEY (isbn)
    VALUES ('1984', 'George Orwell', '9788499890944', 1949, 2, 2, false);

MERGE INTO users (dni, name, lastname, email, phone, status, deleted)
    KEY (dni)
    VALUES ('12345678', 'Ana', 'Perez', 'ana@example.com', '111111111', 'VALIDO', false);

MERGE INTO users (dni, name, lastname, email, phone, status, deleted)
    KEY (dni)
    VALUES ('87654321', 'Luis', 'Garcia', 'luis@example.com', '222222222', 'VALIDO', false);
