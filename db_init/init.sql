-- Πίνακας 1: Ασθενείς (Patients)
-- Είναι ο βασικός πίνακας και πρέπει να δημιουργηθεί πρώτος
-- =========================================================

CREATE TABLE IF NOT EXISTS Patients (
    id INT AUTO_INCREMENT PRIMARY KEY,      -- Η βάση δίνει μόνη της το επόμενο νούμερο (1,2,3...)
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    amka VARCHAR(11) UNIQUE NOT NULL,       -- Εξασφαλίζει ότι δεν υπάρχουν ασθενείς με τον ίδιο ΑΜΚΑ.
    phone VARCHAR(15),
    email VARCHAR(100)
);

-- ================================================
-- Πίνακας 2: Ραντεβού (Appointments), 
-- Συνδέει τους ασθενείς με τους γιατρούς.
-- ================================================

CREATE TABLE IF NOT EXISTS Appointments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,                            -- Το id όπως εμφανίζεται στο αρχείο doctors.json
    appointment_date TIMESTAMP NOT NULL, 
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,    -- Πότε δημιουργήθηκε το ραντεβού.
    status VARCHAR(20) DEFAULT 'Scheduled',
    notes TEXT,

    FOREIGN KEY (patient_id) REFERENCES Patients(id) ON DELETE CASCADE  
    -- Αν διαγράψουμε έναν ασθενή η βάση θα διαγράψει αυτόματα και όλα τα ραντεβού του.
);

-- ===================================================
-- Πίνακας 3: Αγαπημένοι Γιατροί (Favorites)
-- Η λίστα με τα Likes των ασθενών.
-- ===================================================

CREATE TABLE IF NOT EXISTS Favorites (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (patient_id) REFERENCES Patients(id) ON DELETE CASCADE,

    UNIQUE KEY unique_fav (patient_id, doctor_id)     
    -- Ορίζουμε το ζευγάρι αυτό να είναι μοναδικό, ένας ασθενής να δεν μπορεί να κάνει like δεύτερη φορά στον ίδιο γιατρό.
);


INSERT INTO Patients (first_name, last_name, amka, phone, email) VALUES
('Giorgos', 'Pappas', '12345678901', '+306971234567', 'giorgos@test.com'),
('Maria', 'Dimou', '09876543210', '+306987654321', 'maria@test.com');

-- Εισάγω δύο ασθενείς ώστε να μπορώ να ελέγξω την λειτουργικότητα της εφαρμογής μου.
