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
    user_id integer,
    guesses integer NOT NULL,
    secret_number integer NOT NULL,
    date_played timestamp without time zone DEFAULT CURRENT_TIMESTAMP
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
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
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

INSERT INTO public.games VALUES (1, 1, 955, 954, '2026-04-28 00:53:15.513579');
INSERT INTO public.games VALUES (2, 1, 822, 821, '2026-04-28 00:53:15.747039');
INSERT INTO public.games VALUES (3, 2, 712, 711, '2026-04-28 00:53:16.039102');
INSERT INTO public.games VALUES (4, 2, 420, 419, '2026-04-28 00:53:16.268277');
INSERT INTO public.games VALUES (5, 1, 846, 843, '2026-04-28 00:53:16.449294');
INSERT INTO public.games VALUES (6, 1, 468, 467, '2026-04-28 00:53:16.648282');
INSERT INTO public.games VALUES (7, 1, 925, 924, '2026-04-28 00:53:16.831154');
INSERT INTO public.games VALUES (8, 3, 46, 45, '2026-04-28 00:54:19.502977');
INSERT INTO public.games VALUES (9, 3, 711, 710, '2026-04-28 00:54:19.743371');
INSERT INTO public.games VALUES (10, 4, 106, 105, '2026-04-28 00:54:19.985127');
INSERT INTO public.games VALUES (11, 4, 749, 748, '2026-04-28 00:54:20.211694');
INSERT INTO public.games VALUES (12, 3, 639, 636, '2026-04-28 00:54:20.425467');
INSERT INTO public.games VALUES (13, 3, 146, 145, '2026-04-28 00:54:20.61342');
INSERT INTO public.games VALUES (14, 3, 308, 307, '2026-04-28 00:54:20.77097');
INSERT INTO public.games VALUES (15, 5, 520, 519, '2026-04-28 00:54:29.704775');
INSERT INTO public.games VALUES (16, 5, 136, 135, '2026-04-28 00:54:29.914046');
INSERT INTO public.games VALUES (17, 6, 741, 740, '2026-04-28 00:54:30.203376');
INSERT INTO public.games VALUES (18, 6, 143, 142, '2026-04-28 00:54:30.390205');
INSERT INTO public.games VALUES (19, 5, 219, 216, '2026-04-28 00:54:30.543636');
INSERT INTO public.games VALUES (20, 5, 388, 387, '2026-04-28 00:54:30.698977');
INSERT INTO public.games VALUES (21, 5, 456, 455, '2026-04-28 00:54:30.863138');
INSERT INTO public.games VALUES (22, 7, 9, 524, '2026-04-28 00:56:23.510386');
INSERT INTO public.games VALUES (23, 8, 584, 583, '2026-04-28 00:58:46.958572');
INSERT INTO public.games VALUES (24, 8, 489, 488, '2026-04-28 00:58:47.172219');
INSERT INTO public.games VALUES (25, 9, 465, 464, '2026-04-28 00:58:47.475534');
INSERT INTO public.games VALUES (26, 9, 550, 549, '2026-04-28 00:58:47.644219');
INSERT INTO public.games VALUES (27, 8, 1000, 997, '2026-04-28 00:58:47.871089');
INSERT INTO public.games VALUES (28, 8, 892, 891, '2026-04-28 00:58:48.054249');
INSERT INTO public.games VALUES (29, 8, 356, 355, '2026-04-28 00:58:48.285093');
INSERT INTO public.games VALUES (30, 10, 369, 368, '2026-04-28 00:59:33.148783');
INSERT INTO public.games VALUES (31, 10, 503, 502, '2026-04-28 00:59:33.327447');
INSERT INTO public.games VALUES (32, 11, 886, 885, '2026-04-28 00:59:33.682422');
INSERT INTO public.games VALUES (33, 11, 743, 742, '2026-04-28 00:59:33.906729');
INSERT INTO public.games VALUES (34, 10, 22, 19, '2026-04-28 00:59:34.090952');
INSERT INTO public.games VALUES (35, 10, 803, 802, '2026-04-28 00:59:34.280169');
INSERT INTO public.games VALUES (36, 10, 467, 466, '2026-04-28 00:59:34.446233');


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (2, 'user_1777351995197', 2, 420);
INSERT INTO public.users VALUES (1, 'user_1777351995198', 5, 468);
INSERT INTO public.users VALUES (4, 'user_1777352059255', 2, 749);
INSERT INTO public.users VALUES (3, 'user_1777352059256', 5, 146);
INSERT INTO public.users VALUES (6, 'user_1777352069391', 2, 143);
INSERT INTO public.users VALUES (5, 'user_1777352069392', 5, 136);
INSERT INTO public.users VALUES (7, 'Tafara', 1, NULL);
INSERT INTO public.users VALUES (9, 'user_1777352326615', 2, 465);
INSERT INTO public.users VALUES (8, 'user_1777352326616', 5, 356);
INSERT INTO public.users VALUES (11, 'user_1777352372826', 2, 743);
INSERT INTO public.users VALUES (10, 'user_1777352372827', 5, 22);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 36, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 11, true);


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

