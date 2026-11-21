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
-- Name: dark; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.dark (
    dark_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.dark OWNER TO freecodecamp;

--
-- Name: dark_dark_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.dark_dark_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.dark_dark_id_seq OWNER TO freecodecamp;

--
-- Name: dark_dark_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.dark_dark_id_seq OWNED BY public.dark.dark_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_types character varying(100) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,2)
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
    name character varying(30) NOT NULL,
    description text NOT NULL,
    moon_weight numeric NOT NULL,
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
    name character varying(30) NOT NULL,
    has_life boolean NOT NULL,
    planet_types text,
    has_moon boolean NOT NULL,
    order_planet numeric NOT NULL,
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
    name character varying(30) NOT NULL,
    is_spherical boolean NOT NULL,
    description text NOT NULL,
    distance_from_earth integer NOT NULL,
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
-- Name: dark dark_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dark ALTER COLUMN dark_id SET DEFAULT nextval('public.dark_dark_id_seq'::regclass);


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
-- Data for Name: dark; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.dark VALUES (1, 'DARK', 'TEXT 1');
INSERT INTO public.dark VALUES (2, 'agds', 'Text 2');
INSERT INTO public.dark VALUES (3, 'Dark 3', 'TExt 3');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 13600, 0.00);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10000, 2.54);
INSERT INTO public.galaxy VALUES (3, 'Triangulm', 'Spiral', 10000, 2.73);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 'Irregular', 13000, 0.16);
INSERT INTO public.galaxy VALUES (5, 'Whirpool', 'Spiral', 400, 23.73);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'Lenticular', 13250, 29.30);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Only natural satellite of Earth', 734.2, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger moon of Mars', 0.000107, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller moon of Mars', 0.0000148, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Most volcanically active body', 893.2, 6);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy moon with subsurface ocean', 480, 6);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in the Solar System', 1481.9, 6);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered moon of Jupiter', 1075.9, 6);
INSERT INTO public.moon VALUES (8, 'Titan', 'Moon with thick atmosphere', 1345.2, 7);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Moon with water geysers', 1.08, 7);
INSERT INTO public.moon VALUES (10, 'Rhea', 'Second largest moon of Saturn', 23.1, 7);
INSERT INTO public.moon VALUES (11, 'Iapetus', 'Two-toned moon of Saturn', 18.06, 7);
INSERT INTO public.moon VALUES (12, 'Mimas', 'Moon with giant Herschel crater', 0.375, 7);
INSERT INTO public.moon VALUES (13, 'Dione', 'Icy moon with bright cliffs', 11.0, 7);
INSERT INTO public.moon VALUES (14, 'Tethys', 'Icy moon with huge canyon', 6.17, 7);
INSERT INTO public.moon VALUES (15, 'Titania', 'Largest moon of Uranus', 34.0, 8);
INSERT INTO public.moon VALUES (16, 'Oberon', 'Outermost major moon of Uranus', 30.8, 8);
INSERT INTO public.moon VALUES (17, 'Miranda', 'Moon with extreme cliffs', 0.64, 8);
INSERT INTO public.moon VALUES (18, 'Ariel', 'Brightest moon of Uranus', 12.5, 8);
INSERT INTO public.moon VALUES (19, 'Triton', 'Retrograde moon of Neptune', 214, 9);
INSERT INTO public.moon VALUES (20, 'Charon', 'Largest moon of Pluto', 15.86, 10);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, 'Terrestrial', false, 1, 1);
INSERT INTO public.planet VALUES (2, 'Venus', false, 'Terrestrial', false, 2, 1);
INSERT INTO public.planet VALUES (3, 'Earth', true, 'Terrestrial', true, 3, 1);
INSERT INTO public.planet VALUES (4, 'Mars', false, 'Terrestrial', true, 4, 1);
INSERT INTO public.planet VALUES (5, 'Ceres', false, 'Dwarf', false, 4.5, 1);
INSERT INTO public.planet VALUES (6, 'Jupiter', false, 'Gas giant', true, 5, 1);
INSERT INTO public.planet VALUES (7, 'Saturn', false, 'Gas giant', true, 6, 1);
INSERT INTO public.planet VALUES (8, 'Uranus', false, 'Ice giant', true, 7, 1);
INSERT INTO public.planet VALUES (9, 'Neptune', false, 'Ice giant', true, 8, 1);
INSERT INTO public.planet VALUES (10, 'Pluto', false, 'Dwarf', true, 9, 1);
INSERT INTO public.planet VALUES (11, 'Makemake', false, 'Dwarf', true, 10, 1);
INSERT INTO public.planet VALUES (12, 'Eris', false, 'Dwarf', true, 11, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', true, 'Star at the center of the Solar System', 9, 1);
INSERT INTO public.star VALUES (2, 'Sirius', true, 'Brightest star in the night sky', 9, 2);
INSERT INTO public.star VALUES (3, 'Vega', true, 'Bright star in Lyra', 25, 1);
INSERT INTO public.star VALUES (4, 'Polaris', true, 'North Star in Ursa Minor', 433, 1);
INSERT INTO public.star VALUES (5, 'Rigel', true, 'Blue supergiant in Orion', 860, 1);
INSERT INTO public.star VALUES (6, 'Proxima Centauri', true, 'Closest star to the Sun', 4, 1);


--
-- Name: dark_dark_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.dark_dark_id_seq', 3, true);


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
-- Name: dark dark_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dark
    ADD CONSTRAINT dark_name_key UNIQUE (name);


--
-- Name: dark dark_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dark
    ADD CONSTRAINT dark_pkey PRIMARY KEY (dark_id);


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
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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
-- PostgreSQL database dump complete
--

