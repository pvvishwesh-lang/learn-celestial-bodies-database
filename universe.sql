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
-- Name: black_hole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_hole (
    black_hole_id integer NOT NULL,
    distance_from_earth integer NOT NULL,
    name character varying(255),
    age numeric NOT NULL,
    is_supermassive boolean,
    is_galactic_center boolean,
    galaxy_id integer
);


ALTER TABLE public.black_hole OWNER TO freecodecamp;

--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.black_hole_black_hole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.black_hole_black_hole_id_seq OWNER TO freecodecamp;

--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.black_hole_black_hole_id_seq OWNED BY public.black_hole.black_hole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    no_of_stars integer NOT NULL,
    no_of_planets integer NOT NULL,
    no_of_systems numeric NOT NULL,
    is_elliptic boolean,
    is_spiral boolean,
    is_irregular boolean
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
    planet_id integer,
    age numeric NOT NULL,
    size integer NOT NULL,
    gravitational_force integer,
    name character varying(255) NOT NULL,
    is_rocky boolean,
    is_volcanic boolean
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
    star_id integer,
    age integer NOT NULL,
    no_of_moons numeric,
    system text,
    is_gas_giant boolean,
    is_rocky boolean,
    life_probability integer,
    name character varying(255)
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
    name character varying(255) NOT NULL,
    no_of_planets integer NOT NULL,
    type text NOT NULL,
    age numeric,
    temperature integer NOT NULL,
    color text,
    is_future_supernova boolean,
    is_future_blackhole boolean,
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
-- Name: black_hole black_hole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole ALTER COLUMN black_hole_id SET DEFAULT nextval('public.black_hole_black_hole_id_seq'::regclass);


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
-- Data for Name: black_hole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_hole VALUES (1, 1050, 'BlackHole_1', 110, false, false, 1);
INSERT INTO public.black_hole VALUES (2, 1100, 'BlackHole_2', 120, false, false, 2);
INSERT INTO public.black_hole VALUES (3, 1150, 'BlackHole_3', 130, false, false, 3);
INSERT INTO public.black_hole VALUES (4, 1200, 'BlackHole_4', 140, true, false, 4);
INSERT INTO public.black_hole VALUES (5, 1250, 'BlackHole_5', 150, false, true, 5);
INSERT INTO public.black_hole VALUES (6, 1300, 'BlackHole_6', 160, false, false, 6);
INSERT INTO public.black_hole VALUES (7, 1350, 'BlackHole_7', 170, false, false, 7);
INSERT INTO public.black_hole VALUES (8, 1400, 'BlackHole_8', 180, true, false, 8);
INSERT INTO public.black_hole VALUES (9, 1450, 'BlackHole_9', 190, false, false, 9);
INSERT INTO public.black_hole VALUES (10, 1500, 'BlackHole_10', 200, false, true, 10);
INSERT INTO public.black_hole VALUES (11, 1550, 'BlackHole_11', 210, false, false, 11);
INSERT INTO public.black_hole VALUES (12, 1600, 'BlackHole_12', 220, true, false, 12);
INSERT INTO public.black_hole VALUES (13, 1650, 'BlackHole_13', 230, false, false, 13);
INSERT INTO public.black_hole VALUES (14, 1700, 'BlackHole_14', 240, false, false, 14);
INSERT INTO public.black_hole VALUES (15, 1750, 'BlackHole_15', 250, false, true, 15);
INSERT INTO public.black_hole VALUES (16, 1800, 'BlackHole_16', 260, true, false, 16);
INSERT INTO public.black_hole VALUES (17, 1850, 'BlackHole_17', 270, false, false, 17);
INSERT INTO public.black_hole VALUES (18, 1900, 'BlackHole_18', 280, false, false, 18);
INSERT INTO public.black_hole VALUES (19, 1950, 'BlackHole_19', 290, false, false, 19);
INSERT INTO public.black_hole VALUES (20, 2000, 'BlackHole_20', 300, true, true, 20);
INSERT INTO public.black_hole VALUES (21, 2050, 'BlackHole_21', 310, false, false, 21);
INSERT INTO public.black_hole VALUES (22, 2100, 'BlackHole_22', 320, false, false, 22);
INSERT INTO public.black_hole VALUES (23, 2150, 'BlackHole_23', 330, false, false, 23);
INSERT INTO public.black_hole VALUES (24, 2200, 'BlackHole_24', 340, true, false, 24);
INSERT INTO public.black_hole VALUES (25, 2250, 'BlackHole_25', 350, false, true, 25);
INSERT INTO public.black_hole VALUES (26, 2300, 'BlackHole_26', 360, false, false, 26);
INSERT INTO public.black_hole VALUES (27, 2350, 'BlackHole_27', 370, false, false, 27);
INSERT INTO public.black_hole VALUES (28, 2400, 'BlackHole_28', 380, true, false, 28);
INSERT INTO public.black_hole VALUES (29, 2450, 'BlackHole_29', 390, false, false, 29);
INSERT INTO public.black_hole VALUES (30, 2500, 'BlackHole_30', 400, false, true, 30);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Galaxy_1', 52, 103, 21, false, true, false);
INSERT INTO public.galaxy VALUES (2, 'Galaxy_2', 54, 106, 22, false, false, true);
INSERT INTO public.galaxy VALUES (3, 'Galaxy_3', 56, 109, 23, true, false, false);
INSERT INTO public.galaxy VALUES (4, 'Galaxy_4', 58, 112, 24, false, true, false);
INSERT INTO public.galaxy VALUES (5, 'Galaxy_5', 60, 115, 25, false, false, true);
INSERT INTO public.galaxy VALUES (6, 'Galaxy_6', 62, 118, 26, true, false, false);
INSERT INTO public.galaxy VALUES (7, 'Galaxy_7', 64, 121, 27, false, true, false);
INSERT INTO public.galaxy VALUES (8, 'Galaxy_8', 66, 124, 28, false, false, true);
INSERT INTO public.galaxy VALUES (9, 'Galaxy_9', 68, 127, 29, true, false, false);
INSERT INTO public.galaxy VALUES (10, 'Galaxy_10', 70, 130, 30, false, true, false);
INSERT INTO public.galaxy VALUES (11, 'Galaxy_11', 72, 133, 31, false, false, true);
INSERT INTO public.galaxy VALUES (12, 'Galaxy_12', 74, 136, 32, true, false, false);
INSERT INTO public.galaxy VALUES (13, 'Galaxy_13', 76, 139, 33, false, true, false);
INSERT INTO public.galaxy VALUES (14, 'Galaxy_14', 78, 142, 34, false, false, true);
INSERT INTO public.galaxy VALUES (15, 'Galaxy_15', 80, 145, 35, true, false, false);
INSERT INTO public.galaxy VALUES (16, 'Galaxy_16', 82, 148, 36, false, true, false);
INSERT INTO public.galaxy VALUES (17, 'Galaxy_17', 84, 151, 37, false, false, true);
INSERT INTO public.galaxy VALUES (18, 'Galaxy_18', 86, 154, 38, true, false, false);
INSERT INTO public.galaxy VALUES (19, 'Galaxy_19', 88, 157, 39, false, true, false);
INSERT INTO public.galaxy VALUES (20, 'Galaxy_20', 90, 160, 40, false, false, true);
INSERT INTO public.galaxy VALUES (21, 'Galaxy_21', 92, 163, 41, true, false, false);
INSERT INTO public.galaxy VALUES (22, 'Galaxy_22', 94, 166, 42, false, true, false);
INSERT INTO public.galaxy VALUES (23, 'Galaxy_23', 96, 169, 43, false, false, true);
INSERT INTO public.galaxy VALUES (24, 'Galaxy_24', 98, 172, 44, true, false, false);
INSERT INTO public.galaxy VALUES (25, 'Galaxy_25', 100, 175, 45, false, true, false);
INSERT INTO public.galaxy VALUES (26, 'Galaxy_26', 102, 178, 46, false, false, true);
INSERT INTO public.galaxy VALUES (27, 'Galaxy_27', 104, 181, 47, true, false, false);
INSERT INTO public.galaxy VALUES (28, 'Galaxy_28', 106, 184, 48, false, true, false);
INSERT INTO public.galaxy VALUES (29, 'Galaxy_29', 108, 187, 49, false, false, true);
INSERT INTO public.galaxy VALUES (30, 'Galaxy_30', 110, 190, 50, true, false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1, 0.5, 1010, 3, 'Moon_1', false, false);
INSERT INTO public.moon VALUES (2, 2, 1.0, 1020, 5, 'Moon_2', true, false);
INSERT INTO public.moon VALUES (3, 3, 1.5, 1030, 7, 'Moon_3', false, true);
INSERT INTO public.moon VALUES (4, 4, 2.0, 1040, 9, 'Moon_4', true, false);
INSERT INTO public.moon VALUES (5, 5, 2.5, 1050, 11, 'Moon_5', false, false);
INSERT INTO public.moon VALUES (6, 6, 3.0, 1060, 13, 'Moon_6', true, true);
INSERT INTO public.moon VALUES (7, 7, 3.5, 1070, 15, 'Moon_7', false, false);
INSERT INTO public.moon VALUES (8, 8, 4.0, 1080, 17, 'Moon_8', true, false);
INSERT INTO public.moon VALUES (9, 9, 4.5, 1090, 19, 'Moon_9', false, true);
INSERT INTO public.moon VALUES (10, 10, 5.0, 1100, 21, 'Moon_10', true, false);
INSERT INTO public.moon VALUES (11, 11, 5.5, 1110, 23, 'Moon_11', false, false);
INSERT INTO public.moon VALUES (12, 12, 6.0, 1120, 25, 'Moon_12', true, true);
INSERT INTO public.moon VALUES (13, 13, 6.5, 1130, 27, 'Moon_13', false, false);
INSERT INTO public.moon VALUES (14, 14, 7.0, 1140, 29, 'Moon_14', true, false);
INSERT INTO public.moon VALUES (15, 15, 7.5, 1150, 31, 'Moon_15', false, true);
INSERT INTO public.moon VALUES (16, 16, 8.0, 1160, 33, 'Moon_16', true, false);
INSERT INTO public.moon VALUES (17, 17, 8.5, 1170, 35, 'Moon_17', false, false);
INSERT INTO public.moon VALUES (18, 18, 9.0, 1180, 37, 'Moon_18', true, true);
INSERT INTO public.moon VALUES (19, 19, 9.5, 1190, 39, 'Moon_19', false, false);
INSERT INTO public.moon VALUES (20, 20, 10.0, 1200, 41, 'Moon_20', true, false);
INSERT INTO public.moon VALUES (21, 21, 10.5, 1210, 43, 'Moon_21', false, true);
INSERT INTO public.moon VALUES (22, 22, 11.0, 1220, 45, 'Moon_22', true, false);
INSERT INTO public.moon VALUES (23, 23, 11.5, 1230, 47, 'Moon_23', false, false);
INSERT INTO public.moon VALUES (24, 24, 12.0, 1240, 49, 'Moon_24', true, true);
INSERT INTO public.moon VALUES (25, 25, 12.5, 1250, 51, 'Moon_25', false, false);
INSERT INTO public.moon VALUES (26, 26, 13.0, 1260, 53, 'Moon_26', true, false);
INSERT INTO public.moon VALUES (27, 27, 13.5, 1270, 55, 'Moon_27', false, true);
INSERT INTO public.moon VALUES (28, 28, 14.0, 1280, 57, 'Moon_28', true, false);
INSERT INTO public.moon VALUES (29, 29, 14.5, 1290, 59, 'Moon_29', false, false);
INSERT INTO public.moon VALUES (30, 30, 15.0, 1300, 61, 'Moon_30', true, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 1, 1, 'System_1', false, true, 1, 'Planet_1');
INSERT INTO public.planet VALUES (2, 2, 2, 2, 'System_2', false, false, 2, 'Planet_2');
INSERT INTO public.planet VALUES (3, 3, 2, 3, 'System_3', true, false, 3, 'Planet_3');
INSERT INTO public.planet VALUES (4, 4, 3, 4, 'System_4', false, true, 4, 'Planet_4');
INSERT INTO public.planet VALUES (5, 5, 4, 0, 'System_5', false, false, 5, 'Planet_5');
INSERT INTO public.planet VALUES (6, 6, 5, 1, 'System_6', true, false, 6, 'Planet_6');
INSERT INTO public.planet VALUES (7, 7, 6, 2, 'System_7', false, true, 7, 'Planet_7');
INSERT INTO public.planet VALUES (8, 8, 6, 3, 'System_8', false, false, 8, 'Planet_8');
INSERT INTO public.planet VALUES (9, 9, 7, 4, 'System_9', true, false, 9, 'Planet_9');
INSERT INTO public.planet VALUES (10, 10, 8, 0, 'System_10', false, true, 10, 'Planet_10');
INSERT INTO public.planet VALUES (11, 11, 9, 1, 'System_11', false, false, 11, 'Planet_11');
INSERT INTO public.planet VALUES (12, 12, 10, 2, 'System_12', true, false, 12, 'Planet_12');
INSERT INTO public.planet VALUES (13, 13, 10, 3, 'System_13', false, true, 13, 'Planet_13');
INSERT INTO public.planet VALUES (14, 14, 11, 4, 'System_14', false, false, 14, 'Planet_14');
INSERT INTO public.planet VALUES (15, 15, 12, 0, 'System_15', true, false, 15, 'Planet_15');
INSERT INTO public.planet VALUES (16, 16, 13, 1, 'System_16', false, true, 16, 'Planet_16');
INSERT INTO public.planet VALUES (17, 17, 14, 2, 'System_17', false, false, 17, 'Planet_17');
INSERT INTO public.planet VALUES (18, 18, 14, 3, 'System_18', true, false, 18, 'Planet_18');
INSERT INTO public.planet VALUES (19, 19, 15, 4, 'System_19', false, true, 19, 'Planet_19');
INSERT INTO public.planet VALUES (20, 20, 16, 0, 'System_20', false, false, 20, 'Planet_20');
INSERT INTO public.planet VALUES (21, 21, 17, 1, 'System_21', true, false, 21, 'Planet_21');
INSERT INTO public.planet VALUES (22, 22, 18, 2, 'System_22', false, true, 22, 'Planet_22');
INSERT INTO public.planet VALUES (23, 23, 18, 3, 'System_23', false, false, 23, 'Planet_23');
INSERT INTO public.planet VALUES (24, 24, 19, 4, 'System_24', true, false, 24, 'Planet_24');
INSERT INTO public.planet VALUES (25, 25, 20, 0, 'System_25', false, true, 25, 'Planet_25');
INSERT INTO public.planet VALUES (26, 26, 21, 1, 'System_26', false, false, 26, 'Planet_26');
INSERT INTO public.planet VALUES (27, 27, 22, 2, 'System_27', true, false, 27, 'Planet_27');
INSERT INTO public.planet VALUES (28, 28, 22, 3, 'System_28', false, true, 28, 'Planet_28');
INSERT INTO public.planet VALUES (29, 29, 23, 4, 'System_29', false, false, 29, 'Planet_29');
INSERT INTO public.planet VALUES (30, 30, 24, 0, 'System_30', true, false, 30, 'Planet_30');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Star_1', 2, 'Yellow Star', 1.5, 3100, 'Yellow', false, false, 1);
INSERT INTO public.star VALUES (2, 'Star_2', 3, 'Blue Giant', 2.0, 3200, 'Blue', false, false, 2);
INSERT INTO public.star VALUES (3, 'Star_3', 4, 'Red Dwarf', 2.5, 3300, 'Red', false, false, 3);
INSERT INTO public.star VALUES (4, 'Star_4', 5, 'Yellow Star', 3.0, 3400, 'Yellow', false, false, 4);
INSERT INTO public.star VALUES (5, 'Star_5', 6, 'Blue Giant', 3.5, 3500, 'Blue', true, false, 5);
INSERT INTO public.star VALUES (6, 'Star_6', 7, 'Red Dwarf', 4.0, 3600, 'Red', false, false, 6);
INSERT INTO public.star VALUES (7, 'Star_7', 8, 'Yellow Star', 4.5, 3700, 'Yellow', false, true, 7);
INSERT INTO public.star VALUES (8, 'Star_8', 9, 'Blue Giant', 5.0, 3800, 'Blue', false, false, 8);
INSERT INTO public.star VALUES (9, 'Star_9', 10, 'Red Dwarf', 5.5, 3900, 'Red', false, false, 9);
INSERT INTO public.star VALUES (10, 'Star_10', 1, 'Yellow Star', 6.0, 4000, 'Yellow', true, false, 10);
INSERT INTO public.star VALUES (11, 'Star_11', 2, 'Blue Giant', 6.5, 4100, 'Blue', false, false, 11);
INSERT INTO public.star VALUES (12, 'Star_12', 3, 'Red Dwarf', 7.0, 4200, 'Red', false, false, 12);
INSERT INTO public.star VALUES (13, 'Star_13', 4, 'Yellow Star', 7.5, 4300, 'Yellow', false, false, 13);
INSERT INTO public.star VALUES (14, 'Star_14', 5, 'Blue Giant', 8.0, 4400, 'Blue', false, true, 14);
INSERT INTO public.star VALUES (15, 'Star_15', 6, 'Red Dwarf', 8.5, 4500, 'Red', true, false, 15);
INSERT INTO public.star VALUES (16, 'Star_16', 7, 'Yellow Star', 9.0, 4600, 'Yellow', false, false, 16);
INSERT INTO public.star VALUES (17, 'Star_17', 8, 'Blue Giant', 9.5, 4700, 'Blue', false, false, 17);
INSERT INTO public.star VALUES (18, 'Star_18', 9, 'Red Dwarf', 10.0, 4800, 'Red', false, false, 18);
INSERT INTO public.star VALUES (19, 'Star_19', 10, 'Yellow Star', 10.5, 4900, 'Yellow', false, false, 19);
INSERT INTO public.star VALUES (20, 'Star_20', 1, 'Blue Giant', 11.0, 5000, 'Blue', true, false, 20);
INSERT INTO public.star VALUES (21, 'Star_21', 2, 'Red Dwarf', 11.5, 5100, 'Red', false, true, 21);
INSERT INTO public.star VALUES (22, 'Star_22', 3, 'Yellow Star', 12.0, 5200, 'Yellow', false, false, 22);
INSERT INTO public.star VALUES (23, 'Star_23', 4, 'Blue Giant', 12.5, 5300, 'Blue', false, false, 23);
INSERT INTO public.star VALUES (24, 'Star_24', 5, 'Red Dwarf', 13.0, 5400, 'Red', false, false, 24);
INSERT INTO public.star VALUES (25, 'Star_25', 6, 'Yellow Star', 13.5, 5500, 'Yellow', true, false, 25);
INSERT INTO public.star VALUES (26, 'Star_26', 7, 'Blue Giant', 14.0, 5600, 'Blue', false, false, 26);
INSERT INTO public.star VALUES (27, 'Star_27', 8, 'Red Dwarf', 14.5, 5700, 'Red', false, false, 27);
INSERT INTO public.star VALUES (28, 'Star_28', 9, 'Yellow Star', 15.0, 5800, 'Yellow', false, true, 28);
INSERT INTO public.star VALUES (29, 'Star_29', 10, 'Blue Giant', 15.5, 5900, 'Blue', false, false, 29);
INSERT INTO public.star VALUES (30, 'Star_30', 1, 'Red Dwarf', 16.0, 6000, 'Red', true, false, 30);


--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.black_hole_black_hole_id_seq', 1, false);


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
-- Name: black_hole black_hole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_name_key UNIQUE (name);


--
-- Name: black_hole black_hole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_pkey PRIMARY KEY (black_hole_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: black_hole black_hole_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star galaxy_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT galaxy_fk FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

