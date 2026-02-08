-- Database Creation
CREATE DATABASE CulturaViva;
USE CulturaViva;

-- Table Creation

CREATE TABLE Usuarios (
    usuario_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre_usuario VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    contrasenia_hash VARCHAR(255) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    telefono VARCHAR(20),
    rol_id INT NOT NULL,
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultimo_login TIMESTAMP NULL,
    FOREIGN KEY (rol_id) REFERENCES Roles(rol_id)
);

-- Artists and Providers
CREATE TABLE CategoriasArte (
    categoria_id INT PRIMARY KEY AUTO_INCREMENT,
    categoria_nombre VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE Artistas (
    artista_id INT PRIMARY KEY AUTO_INCREMENT,
    usuario_id INT,
    categoria_id INT NOT NULL,
    genero VARCHAR(50),
    portafolio text,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES Usuarios(usuario_id),
    FOREIGN KEY (categoria_id) REFERENCES CategoriasArte(categoria_id)
);

CREATE TABLE ProviderTypes (
    provider_type_id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE Providers (
    provider_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    company_name VARCHAR(100) NOT NULL,
    provider_type_id INT NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (provider_type_id) REFERENCES ProviderTypes(provider_type_id)
);

-- Venues
CREATE TABLE VenueTypes (
    venue_type_id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE Venues (
    venue_id INT PRIMARY KEY AUTO_INCREMENT,
    venue_name VARCHAR(100) NOT NULL,
    venue_type_id INT NOT NULL,
    address TEXT NOT NULL,
    capacity INT NOT NULL,
    rental_cost DECIMAL(10,2),
    facilities TEXT,
    equipment TEXT,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (venue_type_id) REFERENCES VenueTypes(venue_type_id)
);

CREATE TABLE VenueAvailability (
    availability_id INT PRIMARY KEY AUTO_INCREMENT,
    venue_id INT NOT NULL,
    available_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    is_booked BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (venue_id) REFERENCES Venues(venue_id)
);

-- Events
CREATE TABLE EventTypes (
    event_type_id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE Events (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    event_name VARCHAR(100) NOT NULL,
    event_type_id INT NOT NULL,
    venue_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    description TEXT,
    estimated_budget DECIMAL(10,2) NOT NULL,
    actual_cost DECIMAL(10,2),
    expected_revenue DECIMAL(10,2),
    actual_revenue DECIMAL(10,2),
    status ENUM('Planned', 'Confirmed', 'In Progress', 'Completed', 'Cancelled') DEFAULT 'Planned',
    created_by INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (event_type_id) REFERENCES EventTypes(event_type_id),
    FOREIGN KEY (venue_id) REFERENCES Venues(venue_id),
    FOREIGN KEY (created_by) REFERENCES Users(user_id)
);

CREATE TABLE EventArtists (
    event_artist_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT NOT NULL,
    artist_id INT NOT NULL,
    performance_date DATE NOT NULL,
    performance_time TIME NOT NULL,
    duration INT NOT NULL, -- in minutes
    fee DECIMAL(10,2) NOT NULL,
    contract_status ENUM('Pending', 'Confirmed', 'Completed', 'Cancelled') DEFAULT 'Pending',
    notes TEXT,
    FOREIGN KEY (event_id) REFERENCES Events(event_id),
    FOREIGN KEY (artist_id) REFERENCES Artists(artist_id)
);

CREATE TABLE EventProviders (
    event_provider_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT NOT NULL,
    provider_id INT NOT NULL,
    service_description TEXT NOT NULL,
    service_date DATE NOT NULL,
    service_start_time TIME NOT NULL,
    service_end_time TIME NOT NULL,
    fee DECIMAL(10,2) NOT NULL,
    contract_status ENUM('Pending', 'Confirmed', 'Completed', 'Cancelled') DEFAULT 'Pending',
    notes TEXT,
    FOREIGN KEY (event_id) REFERENCES Events(event_id),
    FOREIGN KEY (provider_id) REFERENCES Providers(provider_id)
);

-- Tickets and Sales
CREATE TABLE TicketTypes (
    ticket_type_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT NOT NULL,
    type_name VARCHAR(100) NOT NULL, -- e.g. General, VIP, Early Bird
    price DECIMAL(10,2) NOT NULL,
    quantity_available INT NOT NULL,
    description TEXT,
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);

CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_type_id INT NOT NULL,
    purchase_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    buyer_user_id INT,
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50),
    FOREIGN KEY (ticket_type_id) REFERENCES TicketTypes(ticket_type_id),
    FOREIGN KEY (buyer_user_id) REFERENCES Users(user_id)
);

-- Sponsors
CREATE TABLE SponsorshipTypes (
    sponsorship_type_id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE Sponsors (
    sponsor_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE EventSponsors (
    event_sponsor_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT NOT NULL,
    sponsor_id INT NOT NULL,
    sponsorship_type_id INT NOT NULL,
    contribution_amount DECIMAL(10,2),
    contribution_description TEXT,
    contract_status ENUM('Pending', 'Confirmed', 'Completed', 'Cancelled') DEFAULT 'Pending',
    notes TEXT,
    FOREIGN KEY (event_id) REFERENCES Events(event_id),
    FOREIGN KEY (sponsor_id) REFERENCES Sponsors(sponsor_id),
    FOREIGN KEY (sponsorship_type_id) REFERENCES SponsorshipTypes(sponsorship_type_id)
);

-- Public Interaction
CREATE TABLE Memberships (
    membership_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    membership_type ENUM('Regular', 'Premium', 'VIP') NOT NULL,
    start_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    benefits TEXT,
    status ENUM('Active', 'Expired', 'Cancelled') DEFAULT 'Active',
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Surveys (
    survey_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);

CREATE TABLE SurveyQuestions (
    question_id INT PRIMARY KEY AUTO_INCREMENT,
    survey_id INT NOT NULL,
    question_text TEXT NOT NULL,
    question_type ENUM('Multiple Choice', 'Rating', 'Text', 'Yes/No') NOT NULL,
    FOREIGN KEY (survey_id) REFERENCES Surveys(survey_id)
);

CREATE TABLE SurveyResponses (
    response_id INT PRIMARY KEY AUTO_INCREMENT,
    survey_id INT NOT NULL,
    user_id INT, -- Can be NULL for anonymous responses
    response_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    responses text, 
    FOREIGN KEY (survey_id) REFERENCES Surveys(survey_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
