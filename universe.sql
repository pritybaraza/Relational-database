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
    name character varying(100) NOT NULL,
    distance_from_earth integer,
    distance_from_moon integer,
    size numeric,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean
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
    name character varying(100) NOT NULL,
    planet_id integer,
    distance_from_earth integer,
    distance_from_moon integer,
    size numeric,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean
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
    name character varying(100) NOT NULL,
    star_id integer,
    distance_from_earth integer,
    distance_from_moon integer,
    size numeric,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean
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
    name character varying(100) NOT NULL,
    galaxy_id integer,
    distance_from_earth integer,
    distance_from_moon integer,
    size numeric,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean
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
-- Name: sun; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.sun (
    sun_id integer NOT NULL,
    name character varying(100) NOT NULL,
    distance_from_earth integer,
    distance_from_moon integer,
    size numeric,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean
);


ALTER TABLE public.sun OWNER TO freecodecamp;

--
-- Name: sun_sun_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.sun_sun_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.sun_sun_id_seq OWNER TO freecodecamp;

--
-- Name: sun_sun_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.sun_sun_id_seq OWNED BY public.sun.sun_id;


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
-- Name: sun sun_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun ALTER COLUMN sun_id SET DEFAULT nextval('public.sun_sun_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 0, NULL, 105700, 'Our home galaxy', false, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 2537000, NULL, 152000, 'Nearest major galaxy to the Milky Way', false, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 2730000, NULL, 60000, 'A spiral galaxy in the Local Group', false, true);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 163000, NULL, 14000, 'A satellite galaxy of the Milky Way', false, true);
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 200000, NULL, 7000, 'A dwarf galaxy near the Milky Way', false, true);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool Galaxy', 23000000, NULL, 76000, 'A well-known spiral galaxy', false, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 384400, NULL, 3474, 'Earth natural satellite', false, true);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, NULL, NULL, 22.4, 'An inner moon of Mars', false, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, NULL, NULL, 12.4, 'An outer moon of Mars', false, false);
INSERT INTO public.moon VALUES (4, 'Io', 5, NULL, NULL, 3643, 'A volcanically active moon of Jupiter', false, true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, NULL, NULL, 3122, 'An icy moon of Jupiter', false, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, NULL, NULL, 5268, 'The largest moon in the solar system', false, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, NULL, NULL, 4821, 'A heavily cratered moon of Jupiter', false, true);
INSERT INTO public.moon VALUES (8, 'Titan', 6, NULL, NULL, 5150, 'Saturn largest moon', false, true);
INSERT INTO public.moon VALUES (9, 'Rhea', 6, NULL, NULL, 1528, 'A moon of Saturn', false, true);
INSERT INTO public.moon VALUES (10, 'Iapetus', 6, NULL, NULL, 1469, 'A moon with contrasting surface brightness', false, true);
INSERT INTO public.moon VALUES (11, 'Dione', 6, NULL, NULL, 1123, 'An icy moon of Saturn', false, true);
INSERT INTO public.moon VALUES (12, 'Tethys', 6, NULL, NULL, 1062, 'An icy moon of Saturn', false, true);
INSERT INTO public.moon VALUES (13, 'Enceladus', 6, NULL, NULL, 504, 'A moon with water-rich plumes', false, true);
INSERT INTO public.moon VALUES (14, 'Mimas', 6, NULL, NULL, 396, 'A small moon of Saturn', false, true);
INSERT INTO public.moon VALUES (15, 'Hyperion', 6, NULL, NULL, 270, 'An irregularly shaped moon of Saturn', false, false);
INSERT INTO public.moon VALUES (16, 'Miranda', 7, NULL, NULL, 472, 'A moon of Uranus', false, true);
INSERT INTO public.moon VALUES (17, 'Ariel', 7, NULL, NULL, 1158, 'An icy moon of Uranus', false, true);
INSERT INTO public.moon VALUES (18, 'Umbriel', 7, NULL, NULL, 1169, 'A dark moon of Uranus', false, true);
INSERT INTO public.moon VALUES (19, 'Titania', 7, NULL, NULL, 1578, 'The largest moon of Uranus', false, true);
INSERT INTO public.moon VALUES (20, 'Oberon', 7, NULL, NULL, 1523, 'An outer moon of Uranus', false, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 77000000, NULL, 4879, 'The smallest planet in our solar system', false, true);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 41000000, NULL, 12104, 'The hottest planet in our solar system', false, true);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 0, NULL, 12742, 'Our home planet', true, true);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 78000000, NULL, 6779, 'The red planet', false, true);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 628000000, NULL, 139820, 'The largest planet in our solar system', false, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 1200000000, NULL, 116460, 'A gas giant famous for its rings', false, true);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, NULL, NULL, 50724, 'An ice giant with an unusual rotation', false, true);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, NULL, NULL, 49244, 'A distant ice giant', false, true);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, NULL, NULL, 12742, 'An exoplanet orbiting Proxima Centauri', false, true);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1b', 3, NULL, NULL, 11500, 'An exoplanet orbiting TRAPPIST-1', false, true);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1c', 3, NULL, NULL, 11000, 'Another planet orbiting TRAPPIST-1', false, true);
INSERT INTO public.planet VALUES (12, 'Kepler-22b', 4, NULL, NULL, 24000, 'An exoplanet orbiting Kepler-22', false, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 0, NULL, 1392700, 'The star at the center of our solar system', false, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, NULL, NULL, 214000, 'The closest known star to the Sun', false, true);
INSERT INTO public.star VALUES (3, 'TRAPPIST-1', 1, NULL, NULL, 119000, 'A small red dwarf star', false, true);
INSERT INTO public.star VALUES (4, 'Kepler-22', 1, NULL, NULL, 980000, 'A star known to host Kepler-22b', false, true);
INSERT INTO public.star VALUES (5, 'Kepler-452', 1, NULL, NULL, 1450000, 'A star hosting Kepler-452b', false, true);
INSERT INTO public.star VALUES (6, '51 Pegasi', 1, NULL, NULL, 1150000, 'A Sun-like star hosting an exoplanet', false, true);


--
-- Data for Name: sun; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.sun VALUES (1, 'Sun', 0, NULL, 1392700, 'The star at the center of our solar system', false, true);
INSERT INTO public.sun VALUES (2, 'Sirius', NULL, NULL, 2370000, 'The brightest star in the night sky', false, true);
INSERT INTO public.sun VALUES (3, 'Alpha Centauri A', NULL, NULL, 1700000, 'A Sun-like star in the Alpha Centauri system', false, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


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
-- Name: sun_sun_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.sun_sun_id_seq', 3, true);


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
-- Name: sun sun_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun
    ADD CONSTRAINT sun_name_key UNIQUE (name);


--
-- Name: sun sun_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun
    ADD CONSTRAINT sun_pkey PRIMARY KEY (sun_id);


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

