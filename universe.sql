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
-- Name: alien; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.alien (
    alien_id integer NOT NULL,
    name character varying(20) NOT NULL,
    weight numeric NOT NULL,
    age integer
);


ALTER TABLE public.alien OWNER TO freecodecamp;

--
-- Name: alien_alien_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.alien_alien_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.alien_alien_id_seq OWNER TO freecodecamp;

--
-- Name: alien_alien_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.alien_alien_id_seq OWNED BY public.alien.alien_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20) NOT NULL,
    description text,
    age integer,
    population integer NOT NULL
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
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20) NOT NULL,
    description text,
    age integer NOT NULL,
    has_life boolean NOT NULL,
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
    name character varying(20) NOT NULL,
    description text,
    age integer NOT NULL,
    has_life boolean NOT NULL,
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
    name character varying(20) NOT NULL,
    description text,
    age integer NOT NULL,
    has_life boolean NOT NULL,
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
-- Name: alien alien_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.alien ALTER COLUMN alien_id SET DEFAULT nextval('public.alien_alien_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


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
-- Data for Name: alien; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.alien VALUES (1, 'Zorg', 75, 120);
INSERT INTO public.alien VALUES (2, 'Xenon', 210, 450);
INSERT INTO public.alien VALUES (3, 'Blip', 12, 15);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Calea Lactee', 'Galaxia noastra spirala.', 14, 1500000000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Cea mai apropiata de noi.', 10, 2000000000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'O galaxie spirala mica.', 12, 400000000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Nucleu foarte stralucitor.', 13, 800000000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Interactioneaza cu alta.', 0, 160000000);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'Are o gaura neagra activa.', 13, 500000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 'Singurul satelit natural al Pamantului.', 5, false, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Cea mai mare luna a lui Marte.', 5, false, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Cea mai mica luna a lui Marte.', 5, false, 2);
INSERT INTO public.moon VALUES (4, 'Io', 'Cea mai activa lume vulcanica.', 5, false, 4);
INSERT INTO public.moon VALUES (5, 'Europa', 'Are un ocean sub gheata.', 5, true, 4);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Cea mai mare luna din sistem.', 5, false, 4);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Cea mai veche suprafata cratizata.', 5, false, 4);
INSERT INTO public.moon VALUES (8, 'Xylos-1', 'Fragment stancos inghetat.', 5, false, 10);
INSERT INTO public.moon VALUES (9, 'Nova Prime A', 'Satelit cu atmosfera rara.', 2, true, 12);
INSERT INTO public.moon VALUES (10, 'Kepler-B1', 'Luna masiva gazoasa.', 4, false, 7);
INSERT INTO public.moon VALUES (11, 'Kepler-B2', 'Satelit stancos mic.', 4, false, 7);
INSERT INTO public.moon VALUES (12, 'Andromeda Alpha', 'Baza miniera abandonata.', 3, false, 9);
INSERT INTO public.moon VALUES (13, 'Andromeda Beta', 'Munti de gheata carbonica.', 3, false, 9);
INSERT INTO public.moon VALUES (14, 'Cygnus Minor', 'Orbita instabila langa o gaura neagra.', 2, false, 11);
INSERT INTO public.moon VALUES (15, 'Cygnus Major', 'Miez metalic dens.', 2, false, 11);
INSERT INTO public.moon VALUES (16, 'Sirius Fragment', 'Ramasita de asteroid capturata.', 0, false, 5);
INSERT INTO public.moon VALUES (17, 'Venus-1', 'Satelit ipotetic capturat temporar.', 1, false, 3);
INSERT INTO public.moon VALUES (18, 'Rigil Prime', 'Ocean de metan lichid.', 5, false, 6);
INSERT INTO public.moon VALUES (19, 'Titan-X', 'Nori grosi de azot.', 5, true, 4);
INSERT INTO public.moon VALUES (20, 'Z-Moon', 'Satelit artificial antic.', 0, true, 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Pamant', 'Singura planeta confirmata cu viata.', 5, true, 1);
INSERT INTO public.planet VALUES (2, 'Marte', 'Planeta rosie cu urme de apa inghetata.', 5, false, 1);
INSERT INTO public.planet VALUES (3, 'Venus', 'Cea mai fierbinte planeta din sistemul solar.', 5, false, 1);
INSERT INTO public.planet VALUES (4, 'Jupiter', 'Gigant gazos cu o pata rosie uriasa.', 5, false, 1);
INSERT INTO public.planet VALUES (5, 'Sirius B', 'Pitica alba ce orbiteaza Sirius A.', 0, false, 2);
INSERT INTO public.planet VALUES (6, 'Rigil Kentaurus Bb', 'Planeta ipotetica in Alpha Centauri.', 5, false, 3);
INSERT INTO public.planet VALUES (7, 'Kepler-186f', 'Prima planeta de marimea Pamantului in zona locuibila.', 4, true, 6);
INSERT INTO public.planet VALUES (8, 'Kepler-186c', 'Planeta stancoasa foarte apropiata de stea.', 4, false, 6);
INSERT INTO public.planet VALUES (9, 'Andromeda Prime', 'Planeta fictiva intr-un sistem indepartat.', 3, true, 4);
INSERT INTO public.planet VALUES (10, 'Xylos', 'Gigant de gheata fara atmosfera respirabila.', 5, false, 4);
INSERT INTO public.planet VALUES (11, 'Cygnus Exprime', 'Planeta masiva langa o sursa de raze X.', 2, false, 5);
INSERT INTO public.planet VALUES (12, 'Nova Terra', 'Colonie ipotetica intr-un sistem binar.', 2, true, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Soare', 'Sistemul nostru solar central.', 5, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Cea mai strălucitoare stea de pe cerul nopții.', 0, false, 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 'Cea mai apropiată stea de sistemul nostru.', 5, false, 1);
INSERT INTO public.star VALUES (4, 'V762 Cas', 'O stea variabilă vizibilă din Andromeda.', 4, false, 2);
INSERT INTO public.star VALUES (5, 'HD 226860', 'Sistem binar masiv din constelația Lebăda.', 2, false, 4);
INSERT INTO public.star VALUES (6, 'Kepler-186', 'Stea pitică roșie cu planetă în zona locuibilă.', 4, true, 2);


--
-- Name: alien_alien_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.alien_alien_id_seq', 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: alien alien_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.alien
    ADD CONSTRAINT alien_pkey PRIMARY KEY (alien_id);


--
-- Name: galaxy galaxy_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_description_key UNIQUE (description);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_description_key UNIQUE (description);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_description_key UNIQUE (description);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_description_key UNIQUE (description);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: alien unique_alien_age; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.alien
    ADD CONSTRAINT unique_alien_age UNIQUE (age);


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

