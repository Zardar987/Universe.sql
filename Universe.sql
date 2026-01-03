--
-- Celestial Bodies Database
-- For freeCodeCamp Relational Database Certification
--

-- Create database
DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;

\c universe

-- Create galaxy table
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(255) UNIQUE NOT NULL,
    description TEXT,
    age_in_millions_of_years NUMERIC(10,2),
    has_life BOOLEAN DEFAULT FALSE,
    is_spherical BOOLEAN DEFAULT TRUE,
    distance_from_earth NUMERIC(15,2)
);

-- Create star table
CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    galaxy_id INTEGER REFERENCES galaxy(galaxy_id),
    name VARCHAR(255) UNIQUE NOT NULL,
    star_type VARCHAR(50),
    temperature_in_kelvin INTEGER,
    mass_in_solar_masses NUMERIC(10,2)
);

-- Create planet table
CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    star_id INTEGER REFERENCES star(star_id),
    name VARCHAR(255) UNIQUE NOT NULL,
    planet_type VARCHAR(50),
    has_rings BOOLEAN DEFAULT FALSE,
    has_moons BOOLEAN DEFAULT FALSE,
    orbital_period_in_days NUMERIC(10,2)
);

-- Create moon table
CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    planet_id INTEGER REFERENCES planet(planet_id),
    name VARCHAR(255) UNIQUE NOT NULL,
    diameter_in_km NUMERIC(10,2),
    distance_from_planet NUMERIC(10,2)
);

-- Create additional table as required
CREATE TABLE celestial_body_type (
    type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT
);

-- Insert sample data into galaxy
INSERT INTO galaxy (name, description, age_in_millions_of_years, has_life, is_spherical, distance_from_earth)
VALUES 
('Milky Way', 'Our home galaxy', 13600, TRUE, TRUE, 0),
('Andromeda', 'Nearest spiral galaxy', 10000, FALSE, TRUE, 2537000),
('Triangulum Galaxy', 'Third-largest galaxy in Local Group', 6000, FALSE, TRUE, 3000000);

-- Insert sample data into star
INSERT INTO star (galaxy_id, name, star_type, temperature_in_kelvin, mass_in_solar_masses)
VALUES 
(1, 'Sun', 'G-type main-sequence', 5778, 1.00),
(1, 'Proxima Centauri', 'M-type main-sequence', 3042, 0.12),
(1, 'Sirius', 'A-type main-sequence', 9940, 2.02);

-- Insert sample data into planet
INSERT INTO planet (star_id, name, planet_type, has_rings, has_moons, orbital_period_in_days)
VALUES 
(1, 'Earth', 'Terrestrial', FALSE, TRUE, 365.25),
(1, 'Mars', 'Terrestrial', FALSE, TRUE, 687),
(1, 'Jupiter', 'Gas Giant', TRUE, TRUE, 4333),
(1, 'Saturn', 'Gas Giant', TRUE, TRUE, 10759),
(1, 'Venus', 'Terrestrial', FALSE, FALSE, 225);

-- Insert sample data into moon (at least 20 moons as required)
INSERT INTO moon (planet_id, name, diameter_in_km, distance_from_planet)
VALUES 
(1, 'Moon', 3474, 384400),
(3, 'Io', 3643, 421700),
(3, 'Europa', 3122, 671034),
(3, 'Ganymede', 5268, 1070400),
(3, 'Callisto', 4821, 1882700),
(4, 'Mimas', 396, 185520),
(4, 'Enceladus', 504, 238020),
(4, 'Tethys', 1062, 294660),
(4, 'Dione', 1123, 377400),
(4, 'Rhea', 1528, 527040),
(4, 'Titan', 5149, 1221870),
(4, 'Hyperion', 270, 1481000),
(4, 'Iapetus', 1469, 3561300),
(3, 'Amalthea', 167, 181400),
(3, 'Himalia', 170, 11461000),
(3, 'Elara', 86, 11741000),
(3, 'Pasiphae', 60, 23624000),
(3, 'Sinope', 38, 23939000),
(3, 'Lysithea', 36, 11717000),
(3, 'Carme', 46, 23404000),
(3, 'Ananke', 28, 21276000),
(3, 'Leda', 16, 11165000);

-- Insert into celestial_body_type
INSERT INTO celestial_body_type (type_name, description)
VALUES 
('Galaxy', 'Gravitationally bound system of stars'),
('Star', 'Luminous sphere of plasma'),
('Planet', 'Celestial body orbiting a star'),
('Moon', 'Natural satellite orbiting a planet');

-- Add foreign key constraints (if not already added)
ALTER TABLE star ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES galaxy(galaxy_id);
ALTER TABLE planet ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES star(star_id);
ALTER TABLE moon ADD CONSTRAINT fk_planet FOREIGN KEY (planet_id) REFERENCES planet(planet_id);

-- Create indexes for better performance
CREATE INDEX idx_star_galaxy ON star(galaxy_id);
CREATE INDEX idx_planet_star ON planet(star_id);
CREATE INDEX idx_moon_planet ON moon(planet_id);

-- Add comments to tables
COMMENT ON TABLE galaxy IS 'Contains information about galaxies';
COMMENT ON TABLE star IS 'Contains information about stars within galaxies';
COMMENT ON TABLE planet IS 'Contains information about planets orbiting stars';
COMMENT ON TABLE moon IS 'Contains information about moons orbiting planets';
