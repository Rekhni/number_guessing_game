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
    guesses integer NOT NULL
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
    username character varying(100) NOT NULL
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

INSERT INTO public.games VALUES (1, 4, 11);
INSERT INTO public.games VALUES (2, 5, 582);
INSERT INTO public.games VALUES (3, 5, 517);
INSERT INTO public.games VALUES (4, 6, 441);
INSERT INTO public.games VALUES (5, 6, 330);
INSERT INTO public.games VALUES (6, 5, 896);
INSERT INTO public.games VALUES (7, 5, 216);
INSERT INTO public.games VALUES (8, 5, 714);
INSERT INTO public.games VALUES (9, 7, 427);
INSERT INTO public.games VALUES (10, 7, 979);
INSERT INTO public.games VALUES (11, 8, 935);
INSERT INTO public.games VALUES (12, 8, 233);
INSERT INTO public.games VALUES (13, 7, 847);
INSERT INTO public.games VALUES (14, 7, 549);
INSERT INTO public.games VALUES (15, 7, 650);
INSERT INTO public.games VALUES (16, 10, 304);
INSERT INTO public.games VALUES (17, 10, 630);
INSERT INTO public.games VALUES (18, 11, 646);
INSERT INTO public.games VALUES (19, 11, 617);
INSERT INTO public.games VALUES (20, 10, 357);
INSERT INTO public.games VALUES (21, 10, 613);
INSERT INTO public.games VALUES (22, 10, 864);
INSERT INTO public.games VALUES (23, 12, 517);
INSERT INTO public.games VALUES (24, 12, 831);
INSERT INTO public.games VALUES (25, 13, 396);
INSERT INTO public.games VALUES (26, 13, 471);
INSERT INTO public.games VALUES (27, 12, 116);
INSERT INTO public.games VALUES (28, 12, 710);
INSERT INTO public.games VALUES (29, 12, 300);
INSERT INTO public.games VALUES (30, 14, 525);
INSERT INTO public.games VALUES (31, 14, 140);
INSERT INTO public.games VALUES (32, 15, 160);
INSERT INTO public.games VALUES (33, 15, 526);
INSERT INTO public.games VALUES (34, 14, 414);
INSERT INTO public.games VALUES (35, 14, 342);
INSERT INTO public.games VALUES (36, 14, 352);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1773218549859');
INSERT INTO public.users VALUES (2, 'user_1773218549858');
INSERT INTO public.users VALUES (3, 'Rakhym');
INSERT INTO public.users VALUES (4, 'Omir');
INSERT INTO public.users VALUES (5, 'user_1773218739560');
INSERT INTO public.users VALUES (6, 'user_1773218739559');
INSERT INTO public.users VALUES (7, 'user_1773218809623');
INSERT INTO public.users VALUES (8, 'user_1773218809622');
INSERT INTO public.users VALUES (9, 'adf');
INSERT INTO public.users VALUES (10, 'user_1773219020652');
INSERT INTO public.users VALUES (11, 'user_1773219020650');
INSERT INTO public.users VALUES (12, 'user_1773219058204');
INSERT INTO public.users VALUES (13, 'user_1773219058203');
INSERT INTO public.users VALUES (14, 'user_1773219103449');
INSERT INTO public.users VALUES (15, 'user_1773219103448');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 36, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 15, true);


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

