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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    number_guesses integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 4, 9);
INSERT INTO public.games VALUES (9, 4, 10);
INSERT INTO public.games VALUES (15, 4, 10);
INSERT INTO public.games VALUES (16, 4, 8);
INSERT INTO public.games VALUES (17, 34, 353);
INSERT INTO public.games VALUES (18, 35, 209);
INSERT INTO public.games VALUES (19, 34, 393);
INSERT INTO public.games VALUES (20, 34, 919);
INSERT INTO public.games VALUES (21, 34, 239);
INSERT INTO public.games VALUES (22, 36, 172);
INSERT INTO public.games VALUES (23, 37, 726);
INSERT INTO public.games VALUES (24, 36, 454);
INSERT INTO public.games VALUES (25, 36, 460);
INSERT INTO public.games VALUES (26, 36, 203);
INSERT INTO public.games VALUES (27, 38, 484);
INSERT INTO public.games VALUES (28, 39, 759);
INSERT INTO public.games VALUES (29, 38, 173);
INSERT INTO public.games VALUES (30, 38, 234);
INSERT INTO public.games VALUES (31, 38, 105);
INSERT INTO public.games VALUES (32, 34, 5);
INSERT INTO public.games VALUES (33, 40, 911);
INSERT INTO public.games VALUES (34, 41, 550);
INSERT INTO public.games VALUES (35, 40, 57);
INSERT INTO public.games VALUES (36, 40, 175);
INSERT INTO public.games VALUES (37, 40, 294);
INSERT INTO public.games VALUES (38, 42, 656);
INSERT INTO public.games VALUES (39, 42, 578);
INSERT INTO public.games VALUES (40, 43, 918);
INSERT INTO public.games VALUES (41, 43, 281);
INSERT INTO public.games VALUES (42, 42, 825);
INSERT INTO public.games VALUES (43, 42, 671);
INSERT INTO public.games VALUES (44, 42, 961);
INSERT INTO public.games VALUES (45, 44, 587);
INSERT INTO public.games VALUES (46, 44, 467);
INSERT INTO public.games VALUES (47, 45, 226);
INSERT INTO public.games VALUES (48, 45, 323);
INSERT INTO public.games VALUES (49, 44, 300);
INSERT INTO public.games VALUES (50, 44, 320);
INSERT INTO public.games VALUES (51, 44, 673);
INSERT INTO public.games VALUES (52, 46, 800);
INSERT INTO public.games VALUES (53, 46, 955);
INSERT INTO public.games VALUES (54, 47, 993);
INSERT INTO public.games VALUES (55, 47, 394);
INSERT INTO public.games VALUES (56, 46, 788);
INSERT INTO public.games VALUES (57, 46, 264);
INSERT INTO public.games VALUES (58, 46, 791);
INSERT INTO public.games VALUES (59, 48, 863);
INSERT INTO public.games VALUES (60, 48, 943);
INSERT INTO public.games VALUES (61, 49, 548);
INSERT INTO public.games VALUES (62, 49, 547);
INSERT INTO public.games VALUES (63, 48, 296);
INSERT INTO public.games VALUES (64, 48, 828);
INSERT INTO public.games VALUES (65, 48, 661);
INSERT INTO public.games VALUES (66, 50, 847);
INSERT INTO public.games VALUES (67, 50, 465);
INSERT INTO public.games VALUES (68, 51, 531);
INSERT INTO public.games VALUES (69, 51, 810);
INSERT INTO public.games VALUES (70, 50, 66);
INSERT INTO public.games VALUES (71, 50, 660);
INSERT INTO public.games VALUES (72, 50, 57);
INSERT INTO public.games VALUES (73, 52, 43);
INSERT INTO public.games VALUES (74, 52, 810);
INSERT INTO public.games VALUES (75, 53, 188);
INSERT INTO public.games VALUES (76, 53, 123);
INSERT INTO public.games VALUES (77, 52, 612);
INSERT INTO public.games VALUES (78, 52, 131);
INSERT INTO public.games VALUES (79, 52, 163);
INSERT INTO public.games VALUES (80, 54, 390);
INSERT INTO public.games VALUES (81, 54, 647);
INSERT INTO public.games VALUES (82, 55, 97);
INSERT INTO public.games VALUES (83, 55, 311);
INSERT INTO public.games VALUES (84, 54, 600);
INSERT INTO public.games VALUES (85, 54, 552);
INSERT INTO public.games VALUES (86, 54, 161);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (4, 'TestUser1');
INSERT INTO public.users VALUES (34, 'user_1785796508306');
INSERT INTO public.users VALUES (35, 'user_1785796508305');
INSERT INTO public.users VALUES (36, 'user_1785796724650');
INSERT INTO public.users VALUES (37, 'user_1785796724649');
INSERT INTO public.users VALUES (38, 'user_1785796760021');
INSERT INTO public.users VALUES (39, 'user_1785796760020');
INSERT INTO public.users VALUES (40, 'user_1785797948331');
INSERT INTO public.users VALUES (41, 'user_1785797948330');
INSERT INTO public.users VALUES (42, 'user_1785798235218');
INSERT INTO public.users VALUES (43, 'user_1785798235217');
INSERT INTO public.users VALUES (44, 'user_1785798862144');
INSERT INTO public.users VALUES (45, 'user_1785798862143');
INSERT INTO public.users VALUES (46, 'user_1785798894902');
INSERT INTO public.users VALUES (47, 'user_1785798894901');
INSERT INTO public.users VALUES (48, 'user_1785798914390');
INSERT INTO public.users VALUES (49, 'user_1785798914389');
INSERT INTO public.users VALUES (50, 'user_1785798979434');
INSERT INTO public.users VALUES (51, 'user_1785798979433');
INSERT INTO public.users VALUES (52, 'user_1785799075275');
INSERT INTO public.users VALUES (53, 'user_1785799075274');
INSERT INTO public.users VALUES (54, 'user_1785799321138');
INSERT INTO public.users VALUES (55, 'user_1785799321137');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 86, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 55, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

