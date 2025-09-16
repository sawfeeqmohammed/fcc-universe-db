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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(50) NOT NULL,
    meaning character varying(100),
    quadrant character varying(50),
    description text,
    extra_info integer
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    galaxy_type text,
    age_in_billions_of_years numeric,
    distance_from_earth numeric,
    discovered_year integer,
    constellation_id integer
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
    description text,
    is_spherical boolean,
    lunar_mass numeric,
    planet_id integer NOT NULL,
    discovered_year integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moons_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moons_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moons_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moons_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moons_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    planet_type text,
    earth_mass numeric,
    star_id integer NOT NULL,
    distance_from_earth numeric,
    has_life boolean,
    discovered_year integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planets_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planets_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planets_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planets_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planets_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    star_type text,
    solar_mass numeric,
    distance_from_earth numeric,
    galaxy_id integer NOT NULL,
    discovered_year integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: stars_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.stars_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.stars_star_id_seq OWNER TO freecodecamp;

--
-- Name: stars_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.stars_star_id_seq OWNED BY public.star.star_id;


--
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moons_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planets_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.stars_star_id_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (6, 'Virgo', 'The Virgin', 'SQ2', 'Located in the Virgo cluster, home to the giant elliptical galaxy M87.', 1);
INSERT INTO public.constellation VALUES (7, 'Andromeda', 'The Chained Woman', 'NQ1', 'Hosts the Andromeda Galaxy, the nearest spiral galaxy to the Milky Way.', 2);
INSERT INTO public.constellation VALUES (8, 'Canes Venatici', 'The Hunting Dogs', 'NQ3', 'Contains the Whirlpool Galaxy, famous for its spiral arms and companion galaxy.', 3);
INSERT INTO public.constellation VALUES (9, 'Triangulum', 'The Triangle', 'NQ1', 'Small northern constellation where the Triangulum Galaxy resides.', 4);
INSERT INTO public.constellation VALUES (10, 'Virgo', 'The Virgin', 'SQ2', 'The Sombrero Galaxy lies in Virgo, noted for its bright nucleus and dust lane.', 5);
INSERT INTO public.constellation VALUES (11, 'Dorado', 'The Swordfish', 'SQ1', 'Hosts the Large Magellanic Cloud, a prominent Milky Way satellite.', 6);
INSERT INTO public.constellation VALUES (12, 'Tucana', 'The Toucan', 'SQ1', 'Contains the Small Magellanic Cloud, another Milky Way satellite galaxy.', 7);
INSERT INTO public.constellation VALUES (13, 'Sculptor', 'The Sculptor', 'SQ1', 'Ring galaxy located in Sculptor, formed by a galactic collision.', 8);
INSERT INTO public.constellation VALUES (14, 'Coma Berenices', 'Berenice’s Hair', 'NQ3', 'Known for its dark dust band obscuring part of the galaxy’s nucleus.', 9);
INSERT INTO public.constellation VALUES (15, 'Centaurus', 'The Centaur', 'SQ2', 'Hosts Centaurus A, a peculiar elliptical galaxy with strong radio emissions.', 10);
INSERT INTO public.constellation VALUES (16, 'Ursa Major', 'The Great Bear', 'NQ2', 'Contains the Pinwheel Galaxy, a face-on spiral with striking arms.', 11);
INSERT INTO public.constellation VALUES (17, 'Ursa Major', 'The Great Bear', 'NQ2', 'Home to the Cigar Galaxy, a starburst galaxy with intense star formation.', 12);
INSERT INTO public.constellation VALUES (18, 'Draco', 'The Dragon', 'NQ3', 'Hosts the Tadpole Galaxy, famous for its long tidal tail.', 13);
INSERT INTO public.constellation VALUES (19, 'Canes Venatici', 'The Hunting Dogs', 'NQ3', 'The Sunflower Galaxy shows beautiful spiral arms resembling petals.', 14);
INSERT INTO public.constellation VALUES (20, 'Coma Berenices', 'Berenice’s Hair', 'NQ3', 'Needle Galaxy is a nearly edge-on spiral viewed from Earth.', 15);
INSERT INTO public.constellation VALUES (21, 'Serpens', 'The Serpent', 'NQ3', 'A rare ring galaxy with nearly perfect symmetry.', 16);
INSERT INTO public.constellation VALUES (22, 'Virgo', 'The Virgin', 'SQ2', 'IC 1101 is one of the largest known galaxies, located in Abell 2029 cluster.', 17);
INSERT INTO public.constellation VALUES (23, 'Sagittarius', 'The Archer', 'SQ4', 'Our home galaxy, the Milky Way, spans across multiple constellations but center lies in Sagittarius.', 18);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Messier 87', 'Messier 87 is a cosmic heavyweight — a supergiant galaxy with an iconic black hole, enormous jets, and star clusters. It’s basically the “celebrity galaxy” in astronomy!', 'Elliptical', 12.5, 53, 1781, NULL);
INSERT INTO public.galaxy VALUES (3, 'Whirpool Galaxy', 'The Whirlpool Galaxy, also known as Messier 51a (M51a) or NGC 5194, is an interacting grand-design spiral galaxy with a Seyfert 2 active galactic nucleus.[6][7][8] It lies in the constellation Canes Venatici', 'Spehrical', 0.4, 31, 1773, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'The Andromeda Galaxy is a barred spiral galaxy and is the nearest major galaxy to the Milky Way. It was originally named the Andromeda Nebula and is cataloged as Messier 31', 'Spherical', 10.1, 2.54, 964, 7);
INSERT INTO public.galaxy VALUES (4, 'Triangulum Galaxy (M33)', 'The third-largest galaxy in the Local Group, after the Andromeda and Milky Way.', 'Spiral', 10.3, 3, 1654, 9);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud (LMC)', 'A satellite galaxy of the Milky Way, visible from the Southern Hemisphere.', 'Irregular', 13, 0.163, 1519, 11);
INSERT INTO public.galaxy VALUES (7, 'Small Magellanic Cloud (SMC)', 'Another satellite galaxy of the Milky Way, smaller than LMC.', 'Irregular', 13, 0.2, 1519, 12);
INSERT INTO public.galaxy VALUES (8, 'Cartwheel Galaxy', 'A ring galaxy formed by a past galactic collision.', 'Ring', 0.2, 500, 1941, 13);
INSERT INTO public.galaxy VALUES (10, 'Centaurus A (NGC 5128)', 'A peculiar elliptical galaxy with a prominent dust lane and active radio source.', 'Elliptical', 13, 16, 1826, 15);
INSERT INTO public.galaxy VALUES (13, 'Tadpole Galaxy', 'Known for its long tidal tail formed by gravitational interactions.', 'Distorted Spiral', 0.1, 420, 1999, 18);
INSERT INTO public.galaxy VALUES (16, 'Hoag''s Object', 'A rare ring galaxy with a nearly perfect outer ring.', 'Ring', 10, 600, 1950, 21);
INSERT INTO public.galaxy VALUES (18, 'Milky Way', 'Our home galaxy, a barred spiral galaxy containing the Solar System.', 'Barred Spiral', 13.6, NULL, NULL, 23);
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy (M104)', 'Famous for its bright nucleus and large central bulge resembling a sombrero hat.', 'Spiral', 13, 29, 1781, 6);
INSERT INTO public.galaxy VALUES (9, 'Black Eye Galaxy (M64)', 'Known for its dark dust band obscuring part of its bright nucleus.', 'Spiral', 13, 17, 1779, 8);
INSERT INTO public.galaxy VALUES (11, 'Pinwheel Galaxy (M101)', 'A face-on spiral galaxy with striking spiral arms.', 'Spiral', 13.2, 21, 1781, 10);
INSERT INTO public.galaxy VALUES (12, 'Cigar Galaxy (M82)', 'A starburst galaxy with intense star formation.', 'Irregular', 13, 12, 1774, 14);
INSERT INTO public.galaxy VALUES (14, 'Sunflower Galaxy (M63)', 'Spiral galaxy with bright yellowish core and flocculent arms.', 'Spiral', 13, 27, 1779, 16);
INSERT INTO public.galaxy VALUES (15, 'Needle Galaxy (NGC 4565)', 'A prominent edge-on spiral galaxy, looks like a thin needle in the sky.', 'Edge-on Spiral', 13, 40, 1785, 17);
INSERT INTO public.galaxy VALUES (17, 'IC 1101', 'One of the largest known galaxies, a supergiant elliptical galaxy in Abell 2029 cluster.', 'Elliptical', 12, 1040, 1790, 20);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'Proxima-b-II', 'Icy moon with thin atmosphere', true, 0.002, 9, NULL);
INSERT INTO public.moon VALUES (20, 'Proxima-b-I', 'Rocky moon orbiting Proxima b', true, 0.003, 9, NULL);
INSERT INTO public.moon VALUES (22, 'AC-Bb-I', 'Terrestrial moon around Alpha Centauri Bb', true, 0.004, 10, NULL);
INSERT INTO public.moon VALUES (23, 'AC-Bb-II', 'Frozen moon with cratered surface', false, 0.0025, 10, NULL);
INSERT INTO public.moon VALUES (25, 'Vega-I-b', 'Icy exomoon orbiting Vega I', true, 0.015, 11, NULL);
INSERT INTO public.moon VALUES (24, 'Vega-I-a', 'Gas giant moon with thick atmosphere', true, 0.02, 11, NULL);
INSERT INTO public.moon VALUES (19, 'Moon', 'Earth’s only natural satellite', true, 0.0123, 3, NULL);
INSERT INTO public.moon VALUES (17, 'Phobos', 'Close moon of Mars, fast orbit', false, 0.00001, 4, NULL);
INSERT INTO public.moon VALUES (18, 'Deimos', 'Outer moon of Mars', false, 0.000001, 4, NULL);
INSERT INTO public.moon VALUES (1, 'Io', 'Volcanically active moon of Jupiter', true, 0.015, 5, 1610);
INSERT INTO public.moon VALUES (2, 'Europa', 'Icy surface with subsurface ocean', true, 0.008, 5, 1610);
INSERT INTO public.moon VALUES (3, 'Ganymede', 'Largest moon in the Solar System', true, 0.025, 5, 1610);
INSERT INTO public.moon VALUES (4, 'Callisto', 'Heavily cratered ice-rock moon', true, 0.018, 5, 1610);
INSERT INTO public.moon VALUES (5, 'Titan', 'Largest moon of Saturn with atmosphere', true, 0.0225, 6, 1655);
INSERT INTO public.moon VALUES (6, 'Rhea', 'Second-largest moon of Saturn', true, 0.003, 6, 1672);
INSERT INTO public.moon VALUES (7, 'Iapetus', 'Distinctive two-tone surface moon', true, 0.001, 6, 1671);
INSERT INTO public.moon VALUES (8, 'Dione', 'Saturnian moon with bright ice cliffs', true, 0.001, 6, 1684);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Icy moon with water geysers', true, 0.0007, 6, 1789);
INSERT INTO public.moon VALUES (15, 'Triton', 'Retrograde orbit with geysers', true, 0.0035, 8, NULL);
INSERT INTO public.moon VALUES (16, 'Nereid', 'Highly eccentric orbit', false, 0.00004, 8, NULL);
INSERT INTO public.moon VALUES (10, 'Miranda', 'Smallest of Uranus major moons', true, 0.0007, 7, NULL);
INSERT INTO public.moon VALUES (11, 'Ariel', 'Bright icy moon with canyons', true, 0.0012, 7, NULL);
INSERT INTO public.moon VALUES (12, 'Umbriel', 'Darkest of Uranus moons', true, 0.0012, 7, NULL);
INSERT INTO public.moon VALUES (13, 'Titania', 'Largest moon of Uranus', true, 0.0035, 7, NULL);
INSERT INTO public.moon VALUES (14, 'Oberon', 'Outer major moon of Uranus', true, 0.003, 7, NULL);
INSERT INTO public.moon VALUES (32, 'Andromeda-b1-I', 'Rocky exomoon in Andromeda Galaxy', true, 0.006, 22, NULL);
INSERT INTO public.moon VALUES (33, 'Andromeda-b1-II', 'Small icy moon orbiting Andromeda-b1', false, 0.002, 22, NULL);
INSERT INTO public.moon VALUES (26, 'M33-b1-I', 'Rocky exomoon in Triangulum Galaxy', true, 0.005, 14, NULL);
INSERT INTO public.moon VALUES (27, 'M33-b1-II', 'Icy moon orbiting M33-b1', false, 0.003, 14, NULL);
INSERT INTO public.moon VALUES (28, 'M33-b2-I', 'Gas giant moon with thick clouds', true, 0.025, 15, NULL);
INSERT INTO public.moon VALUES (29, 'M33-b2-II', 'Smaller ice moon orbiting M33-b2', false, 0.002, 15, NULL);
INSERT INTO public.moon VALUES (30, 'Whirlpool-b1-I', 'Gas giant exomoon with storms', true, 0.03, 21, NULL);
INSERT INTO public.moon VALUES (31, 'Whirlpool-b1-II', 'Icy moon in Whirlpool Galaxy', false, 0.004, 21, NULL);
INSERT INTO public.moon VALUES (34, 'LMC-planet1-I', 'Exomoon of Large Magellanic Cloud', true, 0.003, 16, NULL);
INSERT INTO public.moon VALUES (35, 'LMC-planet1-II', 'Frozen icy exomoon', false, 0.0015, 16, NULL);
INSERT INTO public.moon VALUES (36, 'CEN-A1-planet1-I', 'Massive moon orbiting Centaurus A planet', true, 0.02, 18, NULL);
INSERT INTO public.moon VALUES (37, 'CEN-A1-planet1-II', 'Smaller moon in Centaurus A system', false, 0.004, 18, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (11, 'Vega I', 'Gas giant orbiting Vega', 'Gas Giant', 318, 7, 25, false, NULL);
INSERT INTO public.planet VALUES (12, 'Sirius I', 'Hypothetical planet orbiting Sirius', 'Terrestrial', 2, 2, 0.0000086, false, NULL);
INSERT INTO public.planet VALUES (13, 'Betelgeuse I', 'Massive gas giant around Betelgeuse', 'Gas Giant', 500, 3, 642, false, NULL);
INSERT INTO public.planet VALUES (14, 'M33-b1', 'Rocky planet in Triangulum Galaxy', 'Terrestrial', 1, 9, 3, false, NULL);
INSERT INTO public.planet VALUES (15, 'M33-b2', 'Gas giant in Triangulum Galaxy', 'Gas Giant', 318, 10, 3, false, NULL);
INSERT INTO public.planet VALUES (16, 'LMC-planet1', 'Exoplanet in Large Magellanic Cloud', 'Terrestrial', 0.8, 18, 0.163, false, NULL);
INSERT INTO public.planet VALUES (17, 'LMC-planet2', 'Gas giant in LMC', 'Gas Giant', 300, 19, 0.163, false, NULL);
INSERT INTO public.planet VALUES (18, 'CEN-A1-planet1', 'Massive planet around Centaurus A star', 'Gas Giant', 500, 21, 16, false, NULL);
INSERT INTO public.planet VALUES (19, 'M104-planet1', 'Hypothetical planet around M104-Alpha', 'Terrestrial', 2, 13, 29, false, NULL);
INSERT INTO public.planet VALUES (20, 'M101-b1', 'Gas giant in Pinwheel Galaxy', 'Gas Giant', 300, 11, 21, false, NULL);
INSERT INTO public.planet VALUES (21, 'Whirlpool-b1', 'Gas giant in Whirlpool Galaxy', 'Gas Giant', 318, 12, 23, false, NULL);
INSERT INTO public.planet VALUES (22, 'Andromeda-b1', 'Terrestrial planet in Andromeda Galaxy', 'Terrestrial', 1.2, 13, 2.5, false, NULL);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet', 'Terrestrial', 1, 1, 0, true, NULL);
INSERT INTO public.planet VALUES (1, 'Mercury', 'Closest planet to the Sun', 'Terrestrial', 0.055, 1, 0, false, NULL);
INSERT INTO public.planet VALUES (2, 'Venus', 'Second planet from Sun', 'Terrestrial', 0.815, 1, 0, false, NULL);
INSERT INTO public.planet VALUES (4, 'Mars', 'Red planet', 'Terrestrial', 0.107, 1, 0, false, NULL);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas giant', 'Gas Giant', 318, 1, 0, false, NULL);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas giant with rings', 'Biggest planet and Gas Giant', 95, 1, 0, false, NULL);
INSERT INTO public.planet VALUES (8, 'Uranus', 'Gas giant horizontally rotates', 'Ice Giant', 14.53, 1, 0, false, 1781);
INSERT INTO public.planet VALUES (7, 'Neptune', 'Ice giant', 'Ice Giant of Solar system', 17, 1, 0, false, 1846);
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Rocky exoplanet', 'Terrestrial', 1.27, 4, 0.0000042, false, 2016);
INSERT INTO public.planet VALUES (10, 'Alpha Centauri Bb', 'Close-orbiting planet', 'Terrestrial', 1.1, 6, 0.0000043, false, 2012);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Our home star in the Milky Way', 'G-type Main Sequence', 1, 0, 18, NULL);
INSERT INTO public.star VALUES (2, 'Sirius', 'Brightest star in the night sky', 'A-type Main Sequence', 2.1, 0.0000086, 18, NULL);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red supergiant in Orion', 'Red Supergiant', 20, 642, 18, NULL);
INSERT INTO public.star VALUES (5, 'Alpha Centauri A', 'Brightest star in the Alpha Centauri system', 'G-type Main Sequence', 1.1, 0.0000043, 18, NULL);
INSERT INTO public.star VALUES (6, 'Alpha Centauri B', 'Companion star in the Alpha Centauri system', 'K-type Main Sequence', 0.9, 0.0000043, 18, NULL);
INSERT INTO public.star VALUES (7, 'Vega', 'Bright star in Lyra, has circumstellar disk', 'A-type Main Sequence', 2.1, 25, 18, NULL);
INSERT INTO public.star VALUES (8, 'Rigel', 'Blue supergiant in Orion', 'Blue Supergiant', 21, 860, 18, NULL);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 'Closest star to the Sun, hosts Proxima b', 'Red Dwarf', 0.12, 0.0000042, 18, 1915);
INSERT INTO public.star VALUES (9, 'M33-1', 'Massive blue star in Triangulum Galaxy', 'Massive Blue Star', 15, 3, 4, 1654);
INSERT INTO public.star VALUES (10, 'M33-2', 'Red giant in Triangulum Galaxy', 'Red Giant', 5, 3, 4, 1654);
INSERT INTO public.star VALUES (11, 'M33-3', 'Main sequence star in Triangulum Galaxy', 'Main Sequence', 2, 3, 4, 1654);
INSERT INTO public.star VALUES (12, 'M33-4', 'Another star in Triangulum Galaxy', 'Main Sequence', 1.5, 3, 4, 1654);
INSERT INTO public.star VALUES (13, 'M104-Alpha', 'Yellow giant in Sombrero Galaxy', 'Yellow Giant', 4, 29, 5, 1781);
INSERT INTO public.star VALUES (14, 'M104-Beta', 'Main sequence star in Sombrero Galaxy', 'Main Sequence', 1, 29, 5, 1781);
INSERT INTO public.star VALUES (15, 'M104-Gamma', 'Red supergiant in Sombrero Galaxy', 'Red Supergiant', 18, 29, 5, 1781);
INSERT INTO public.star VALUES (16, 'M104-Delta', 'Star in Sombrero Galaxy', 'Red Giant', 4, 29, 5, 1781);
INSERT INTO public.star VALUES (17, 'LMC-1', 'Main sequence star in Large Magellanic Cloud', 'Main Sequence', 3, 0.163, 6, 1519);
INSERT INTO public.star VALUES (18, 'LMC-2', 'Blue supergiant in Large Magellanic Cloud', 'Blue Supergiant', 20, 0.163, 6, 1519);
INSERT INTO public.star VALUES (19, 'LMC-3', 'Red giant in Large Magellanic Cloud', 'Red Giant', 5, 0.163, 6, 1519);
INSERT INTO public.star VALUES (20, 'CEN-A1', 'Massive star in Centaurus A', 'Massive Star', 25, 16, 10, 1826);
INSERT INTO public.star VALUES (21, 'CEN-A2', 'Yellow giant in Centaurus A', 'Yellow Giant', 6, 16, 10, 1826);
INSERT INTO public.star VALUES (22, 'CEN-A3', 'Main sequence star in Centaurus A', 'Main Sequence', 2, 16, 10, 1826);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 23, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 18, true);


--
-- Name: moons_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moons_moon_id_seq', 37, true);


--
-- Name: planets_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planets_planet_id_seq', 22, true);


--
-- Name: stars_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.stars_star_id_seq', 22, true);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


--
-- Name: constellation constellation_ranking_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_ranking_key UNIQUE (extra_info);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moons_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moons_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_pkey PRIMARY KEY (planet_id);


--
-- Name: star stars_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT stars_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: moon unique_moon_name_per_planet; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_name_per_planet UNIQUE (name, planet_id);


--
-- Name: planet unique_planet_name_per_star; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name_per_star UNIQUE (name, star_id);


--
-- Name: star unique_star_name_per_galaxy; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_name_per_galaxy UNIQUE (name, galaxy_id);


--
-- Name: galaxy galaxy_constellation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_constellation_id_fkey FOREIGN KEY (constellation_id) REFERENCES public.constellation(constellation_id);


--
-- Name: moon moons_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moons_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planets_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star stars_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT stars_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

