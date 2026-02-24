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
    gid integer NOT NULL,
    uid integer,
    rounds integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_gid_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_gid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_gid_seq OWNER TO freecodecamp;

--
-- Name: games_gid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_gid_seq OWNED BY public.games.gid;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    uid integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_uid_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_uid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_uid_seq OWNER TO freecodecamp;

--
-- Name: users_uid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_uid_seq OWNED BY public.users.uid;


--
-- Name: games gid; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN gid SET DEFAULT nextval('public.games_gid_seq'::regclass);


--
-- Name: users uid; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN uid SET DEFAULT nextval('public.users_uid_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 9);
INSERT INTO public.games VALUES (2, 4, 575);
INSERT INTO public.games VALUES (3, 4, 469);
INSERT INTO public.games VALUES (4, 5, 280);
INSERT INTO public.games VALUES (5, 5, 699);
INSERT INTO public.games VALUES (6, 4, 996);
INSERT INTO public.games VALUES (7, 4, 63);
INSERT INTO public.games VALUES (8, 4, 569);
INSERT INTO public.games VALUES (9, 6, 91);
INSERT INTO public.games VALUES (10, 6, 112);
INSERT INTO public.games VALUES (11, 7, 986);
INSERT INTO public.games VALUES (12, 7, 358);
INSERT INTO public.games VALUES (13, 6, 611);
INSERT INTO public.games VALUES (14, 6, 655);
INSERT INTO public.games VALUES (15, 6, 359);
INSERT INTO public.games VALUES (16, 8, 661);
INSERT INTO public.games VALUES (17, 8, 513);
INSERT INTO public.games VALUES (18, 9, 357);
INSERT INTO public.games VALUES (19, 9, 434);
INSERT INTO public.games VALUES (20, 8, 957);
INSERT INTO public.games VALUES (21, 8, 996);
INSERT INTO public.games VALUES (22, 8, 536);
INSERT INTO public.games VALUES (23, 10, 5);
INSERT INTO public.games VALUES (24, 11, 550);
INSERT INTO public.games VALUES (25, 11, 419);
INSERT INTO public.games VALUES (26, 12, 306);
INSERT INTO public.games VALUES (27, 12, 861);
INSERT INTO public.games VALUES (28, 11, 618);
INSERT INTO public.games VALUES (29, 11, 395);
INSERT INTO public.games VALUES (30, 11, 411);
INSERT INTO public.games VALUES (31, 13, 358);
INSERT INTO public.games VALUES (32, 13, 495);
INSERT INTO public.games VALUES (33, 14, 748);
INSERT INTO public.games VALUES (34, 14, 472);
INSERT INTO public.games VALUES (35, 13, 592);
INSERT INTO public.games VALUES (36, 13, 31);
INSERT INTO public.games VALUES (37, 13, 380);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Shashi');
INSERT INTO public.users VALUES (2, 'user_1771946822169');
INSERT INTO public.users VALUES (3, 'user_1771946822168');
INSERT INTO public.users VALUES (4, 'user_1771947167350');
INSERT INTO public.users VALUES (5, 'user_1771947167349');
INSERT INTO public.users VALUES (6, 'user_1771947247126');
INSERT INTO public.users VALUES (7, 'user_1771947247125');
INSERT INTO public.users VALUES (8, 'user_1771947258725');
INSERT INTO public.users VALUES (9, 'user_1771947258724');
INSERT INTO public.users VALUES (10, 'Ravi');
INSERT INTO public.users VALUES (11, 'user_1771947293598');
INSERT INTO public.users VALUES (12, 'user_1771947293597');
INSERT INTO public.users VALUES (13, 'user_1771947358353');
INSERT INTO public.users VALUES (14, 'user_1771947358352');


--
-- Name: games_gid_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_gid_seq', 37, true);


--
-- Name: users_uid_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_uid_seq', 14, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (gid);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (uid);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_uid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_uid_fkey FOREIGN KEY (uid) REFERENCES public.users(uid);


--
-- PostgreSQL database dump complete
--

