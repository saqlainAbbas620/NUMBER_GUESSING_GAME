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
    no_trials integer NOT NULL,
    user_id integer NOT NULL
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

INSERT INTO public.games VALUES (1, 116, 1);
INSERT INTO public.games VALUES (2, 94, 2);
INSERT INTO public.games VALUES (3, 255, 1);
INSERT INTO public.games VALUES (4, 995, 1);
INSERT INTO public.games VALUES (5, 851, 1);
INSERT INTO public.games VALUES (6, 16, 4);
INSERT INTO public.games VALUES (7, 98, 4);
INSERT INTO public.games VALUES (8, 477, 5);
INSERT INTO public.games VALUES (9, 426, 5);
INSERT INTO public.games VALUES (10, 139, 4);
INSERT INTO public.games VALUES (11, 924, 4);
INSERT INTO public.games VALUES (12, 331, 4);
INSERT INTO public.games VALUES (13, 590, 6);
INSERT INTO public.games VALUES (14, 624, 7);
INSERT INTO public.games VALUES (15, 415, 6);
INSERT INTO public.games VALUES (16, 994, 6);
INSERT INTO public.games VALUES (17, 490, 6);
INSERT INTO public.games VALUES (18, 21, 8);
INSERT INTO public.games VALUES (19, 231, 9);
INSERT INTO public.games VALUES (20, 912, 8);
INSERT INTO public.games VALUES (21, 1002, 8);
INSERT INTO public.games VALUES (22, 829, 8);
INSERT INTO public.games VALUES (23, 604, 10);
INSERT INTO public.games VALUES (24, 165, 10);
INSERT INTO public.games VALUES (25, 835, 11);
INSERT INTO public.games VALUES (26, 260, 11);
INSERT INTO public.games VALUES (27, 279, 10);
INSERT INTO public.games VALUES (28, 761, 10);
INSERT INTO public.games VALUES (29, 537, 10);
INSERT INTO public.games VALUES (30, 182, 12);
INSERT INTO public.games VALUES (31, 537, 12);
INSERT INTO public.games VALUES (32, 528, 13);
INSERT INTO public.games VALUES (33, 459, 13);
INSERT INTO public.games VALUES (34, 58, 12);
INSERT INTO public.games VALUES (35, 122, 12);
INSERT INTO public.games VALUES (36, 567, 12);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1782379136039');
INSERT INTO public.users VALUES (2, 'user_1782379136038');
INSERT INTO public.users VALUES (3, 'saqlain');
INSERT INTO public.users VALUES (4, 'user_1782379241085');
INSERT INTO public.users VALUES (5, 'user_1782379241084');
INSERT INTO public.users VALUES (6, 'user_1782379287631');
INSERT INTO public.users VALUES (7, 'user_1782379287630');
INSERT INTO public.users VALUES (8, 'user_1782379367949');
INSERT INTO public.users VALUES (9, 'user_1782379367948');
INSERT INTO public.users VALUES (10, 'user_1782379418159');
INSERT INTO public.users VALUES (11, 'user_1782379418158');
INSERT INTO public.users VALUES (12, 'user_1782379505042');
INSERT INTO public.users VALUES (13, 'user_1782379505041');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 36, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 13, true);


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

