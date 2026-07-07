--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_count_millions integer,
    discovery_year integer,
    distance_gly numeric(6,2),
    description text,
    is_spiral boolean,
    has_black_hole boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: life_evidence; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.life_evidence (
    life_evidence_id integer NOT NULL,
    name character varying(50) NOT NULL,
    discovery_year integer,
    methane_detected boolean,
    oxygen_detected boolean,
    water_vapor_detected boolean,
    is_habitable boolean,
    confidence_level numeric(3,2),
    planet_id integer NOT NULL
);


ALTER TABLE public.life_evidence OWNER TO freecodecamp;

--
-- Name: life_evidence_life_evidence_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.life_evidence_life_evidence_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.life_evidence_life_evidence_id_seq OWNER TO freecodecamp;

--
-- Name: life_evidence_life_evidence_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.life_evidence_life_evidence_id_seq OWNED BY public.life_evidence.life_evidence_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    diameter_km integer,
    discovery_year integer,
    surface_gravity_ms2 numeric(6,2),
    description text,
    is_geologically_active boolean,
    has_atmosphere boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    mass_earth_units integer,
    orbital_period_days integer,
    distance_from_star_au numeric(6,2),
    description text,
    has_atmosphere boolean,
    is_terrestrial boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    temperature_k integer,
    age_million_years integer,
    absolute_magnitude numeric(6,2),
    description text,
    has_planets boolean,
    is_variable boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: life_evidence life_evidence_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.life_evidence ALTER COLUMN life_evidence_id SET DEFAULT nextval('public.life_evidence_life_evidence_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 200000, 1610, 0.00, 'Our home galaxy', true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 1000000, 964, 0.02, 'Nearest major galaxy', true, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 40000, 1654, 0.03, 'Member of the Local Group', true, true);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 10000000, 1781, 0.05, 'Giant elliptical galaxy', false, true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 800000, 1767, 0.03, 'Famous for its bright nucleus', true, true);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 100000, 1773, 0.02, 'Interacting spiral galaxy', true, true);


--
-- Data for Name: life_evidence; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.life_evidence VALUES (1, 'Earth Evidence', 1960, false, true, true, true, 1.00, 3);
INSERT INTO public.life_evidence VALUES (2, 'Mars Evidence', 2004, true, false, false, false, 0.60, 4);
INSERT INTO public.life_evidence VALUES (3, 'Europa Evidence', 1990, false, false, true, false, 0.40, 5);
INSERT INTO public.life_evidence VALUES (4, 'Proxima b Evidence', 2016, false, false, false, true, 0.50, 9);
INSERT INTO public.life_evidence VALUES (5, 'Trappist-1e Evidence', 2017, false, true, false, true, 0.70, 12);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3474, 0, 1.62, 'Earth natural satellite', false, false, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 22, 1877, 0.00, 'Mars moon', false, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 12, 1877, 0.00, 'Mars moon', false, false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 3643, 1610, 1.79, 'Volcanic moon of Jupiter', true, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 3121, 1610, 1.31, 'Icy moon with ocean', true, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5268, 1610, 1.42, 'Largest moon', false, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 4820, 1610, 1.23, 'Heavily cratered', false, false, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 5150, 1655, 1.35, 'Thick atmosphere', true, true, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 504, 1789, 0.11, 'Water geysers', true, true, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 396, 1789, 0.06, 'Death star lookalike', false, false, 6);
INSERT INTO public.moon VALUES (11, 'Triton', 2706, 1846, 0.77, 'Neptune moon', true, true, 8);
INSERT INTO public.moon VALUES (12, 'Charon', 1212, 1978, 0.28, 'Pluto moon', false, false, 8);
INSERT INTO public.moon VALUES (13, 'Miranda', 471, 1948, 0.07, 'Uranus moon', false, false, 7);
INSERT INTO public.moon VALUES (14, 'Ariel', 1157, 1851, 0.26, 'Uranus moon', false, false, 7);
INSERT INTO public.moon VALUES (15, 'Umbriel', 1169, 1851, 0.23, 'Uranus moon', false, false, 7);
INSERT INTO public.moon VALUES (16, 'Titania', 1576, 1787, 0.37, 'Uranus moon', false, false, 7);
INSERT INTO public.moon VALUES (17, 'Oberon', 1522, 1787, 0.34, 'Uranus moon', false, false, 7);
INSERT INTO public.moon VALUES (18, 'Proteus', 418, 1989, 0.05, 'Neptune moon', false, false, 8);
INSERT INTO public.moon VALUES (19, 'Nereid', 340, 1949, 0.02, 'Neptune moon', false, false, 8);
INSERT INTO public.moon VALUES (20, 'Larissa', 194, 1981, 0.02, 'Neptune moon', false, false, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 0, 88, 0.39, 'Smallest planet', false, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 225, 0.72, 'Hottest planet', true, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 365, 1.00, 'Life-bearing planet', true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 0, 687, 1.52, 'The red planet', true, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 318, 4333, 5.20, 'Gas giant', true, false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 95, 10759, 9.54, 'Famous for rings', true, false, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 15, 30687, 19.22, 'Ice giant', true, false, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 17, 60190, 30.06, 'Windy planet', true, false, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 1, 11, 0.05, 'Exoplanet in habitable zone', false, true, 2);
INSERT INTO public.planet VALUES (10, 'Kepler-186f', 1, 130, 0.35, 'Earth-sized exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (11, 'HD 209458 b', 220, 3, 0.04, 'Hot Jupiter', true, false, 3);
INSERT INTO public.planet VALUES (12, 'Trappist-1e', 1, 6, 0.02, 'Rocky exoplanet', false, true, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 5778, 4600, 4.83, 'Main sequence star', true, false, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 3042, 4850, 15.53, 'Nearest star to Sun', true, true, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 9940, 300, 1.42, 'Brightest star in night sky', false, false, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 3500, 8, -5.85, 'Red supergiant', false, true, 1);
INSERT INTO public.star VALUES (5, 'Rigel', 12100, 10, -7.84, 'Blue supergiant', false, false, 1);
INSERT INTO public.star VALUES (6, 'Vega', 9602, 450, 0.58, 'Fast spinning star', true, false, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: life_evidence_life_evidence_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.life_evidence_life_evidence_id_seq', 5, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: life_evidence life_evidence_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.life_evidence
    ADD CONSTRAINT life_evidence_name_key UNIQUE (name);


--
-- Name: life_evidence life_evidence_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.life_evidence
    ADD CONSTRAINT life_evidence_pkey PRIMARY KEY (life_evidence_id);


--
-- Name: life_evidence life_evidence_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.life_evidence
    ADD CONSTRAINT life_evidence_planet_id_key UNIQUE (planet_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: life_evidence life_evidence_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.life_evidence
    ADD CONSTRAINT life_evidence_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id) ON DELETE CASCADE;


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

