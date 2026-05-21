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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(45) NOT NULL,
    composition text NOT NULL,
    size_km integer,
    number_of_observations integer,
    distance_km numeric,
    is_spherical boolean,
    is_dangerous boolean
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(45) NOT NULL,
    description text NOT NULL,
    distance_from_earth numeric,
    age_in_millions_of_years integer,
    number_of_stars integer,
    has_life boolean,
    visible_from_earth boolean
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
    name character varying(45) NOT NULL,
    description text NOT NULL,
    temperature integer,
    number_of_craters integer,
    distance_from_planet numeric,
    has_atmosphere boolean,
    is_tidally_locked boolean,
    planet_id integer NOT NULL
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
    name character varying(45) NOT NULL,
    description text NOT NULL,
    number_of_moons integer,
    temperature integer,
    distance_from_earth numeric,
    is_spherical boolean,
    has_atmosphere boolean,
    star_id integer NOT NULL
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
    name character varying(45) NOT NULL,
    description text NOT NULL,
    temperature integer,
    size_km integer,
    radius_km numeric,
    is_spherical boolean,
    visible_from_earth boolean,
    galaxy_id integer NOT NULL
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'rocky and icy body', 945, 1200, 414000000, true, false);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'rocky metallic body', 525, 950, 353000000, false, false);
INSERT INTO public.asteroid VALUES (3, 'Apophis', 'rocky iron-rich asteroid', 370, 500, 31000000, false, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral galaxy containing our solar system', 0, 13600, 2000000000, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest large spiral galaxy to Milky Way', 2537000, 10000, 10000000, false, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy in Local Group', 3000000, 12000, 4000000, false, false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Interacting grand-design spiral galaxy', 23000000, 10000, 1600000, false, false);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Bright galaxy with a large central bulge and dust lane', 29000000, 12000, 80000, false, false);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel Galaxy', 'Ring-shaped galaxy formed by a galactic collision', 500000, 7000, 300000, false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Natural satellite of Earth', -20, 5000, 384400, false, true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Largest moon of Mars', -40, 1200, 9376, false, true, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Small outer moon of Mars', -60, 800, 23460, false, true, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanically active moon of Jupiter', -130, 900, 421700, true, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy moon with subsurface ocean', -160, 1100, 670900, true, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in Solar System', -150, 1300, 1070400, true, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered moon', -140, 4000, 1882700, false, true, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Largest moon of Saturn', -179, 2000, 1221870, true, true, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Ice-covered moon with geysers', -201, 700, 238000, false, true, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Small icy moon of Saturn', -198, 1500, 185540, false, true, 6);
INSERT INTO public.moon VALUES (11, 'Rhea', 'Second largest moon of Saturn', -174, 1700, 527000, false, true, 6);
INSERT INTO public.moon VALUES (12, 'Iapetus', 'Moon with two-tone coloration', -143, 900, 3561000, false, true, 6);
INSERT INTO public.moon VALUES (13, 'Triton', 'Largest moon of Neptune', -235, 600, 354800, true, true, 8);
INSERT INTO public.moon VALUES (14, 'Nereid', 'Irregular moon of Neptune', -220, 300, 5513400, false, false, 8);
INSERT INTO public.moon VALUES (15, 'Oberon', 'Outer moon of Uranus', -190, 1000, 583500, false, true, 7);
INSERT INTO public.moon VALUES (16, 'Titania', 'Largest moon of Uranus', -184, 950, 436300, false, true, 7);
INSERT INTO public.moon VALUES (17, 'Umbriel', 'Dark moon of Uranus', -203, 850, 266000, false, true, 7);
INSERT INTO public.moon VALUES (18, 'Miranda', 'Moon with unusual surface features', -187, 750, 129900, false, true, 7);
INSERT INTO public.moon VALUES (19, 'Charon', 'Largest moon of Pluto', -229, 400, 19571, false, true, 9);
INSERT INTO public.moon VALUES (20, 'Proteus', 'Irregular moon of Neptune', -210, 650, 117600, false, false, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Small rocky planet closest to star', 0, 167, 77000000, true, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hot planet with thick atmosphere', 0, 464, 41000000, true, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Habitable planet with life', 1, 15, 0, true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Red rocky planet', 2, -60, 225000000, true, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest gas giant', 95, -110, 628000000, true, true, 2);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas giant with rings', 145, -140, 1275000000, true, true, 2);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant with tilted axis', 27, -195, 2720000000, true, true, 2);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Windy ice giant', 14, -200, 4350000000, true, true, 2);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 'Exoplanet in habitable zone', 0, 22, 6000000000, true, true, 3);
INSERT INTO public.planet VALUES (10, 'Proxima b', 'Closest exoplanet to Earth', 0, -40, 4300000000, true, false, 3);
INSERT INTO public.planet VALUES (11, 'Gliese 581c', 'Potentially habitable exoplanet', 0, 10, 20000000000, true, true, 3);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', 'Hot Jupiter exoplanet', 0, 1000, 15000000000, true, true, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Star at center of Solar System', 5778, 1391000, 696340, true, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Brightest star in night sky', 9940, 2360000, 1180000, true, true, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red supergiant star', 3500, 617000000, 617000000, true, true, 1);
INSERT INTO public.star VALUES (4, 'Rigel', 'Blue supergiant star', 12100, 116000000, 58000000, true, true, 2);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 'Closest known star to Sun', 3042, 200000, 100000, true, false, 2);
INSERT INTO public.star VALUES (6, 'Vega', 'Bright star in Lyra constellation', 9602, 2730000, 1360000, true, true, 3);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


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
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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

