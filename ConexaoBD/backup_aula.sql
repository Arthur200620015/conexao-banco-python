--
-- PostgreSQL database dump
--

\restrict bZDdamckainmobqjFDwbDirShWKPUdm7A0Y8e239RRaV5HcLBwOo10yg23cGf91

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- Name: clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clientes (
    codigo integer NOT NULL,
    nome character varying(100) NOT NULL,
    sobrenome character varying(100),
    nascimento date,
    genero character varying(20),
    endereco character varying(150),
    numero character varying(20),
    numerotelefone character varying(20),
    email character varying(100)
);


ALTER TABLE public.clientes OWNER TO postgres;

--
-- Name: clientes_codigo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clientes_codigo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clientes_codigo_seq OWNER TO postgres;

--
-- Name: clientes_codigo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clientes_codigo_seq OWNED BY public.clientes.codigo;


--
-- Name: clientes codigo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes ALTER COLUMN codigo SET DEFAULT nextval('public.clientes_codigo_seq'::regclass);


--
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clientes (codigo, nome, sobrenome, nascimento, genero, endereco, numero, numerotelefone, email) FROM stdin;
1	Arthur	Svidzinski	2004-01-01	Masculino	Rua Exemplo	123	42988332352	arthursvidzinskibr@gmail.com
\.


--
-- Name: clientes_codigo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clientes_codigo_seq', 1, true);


--
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (codigo);


--
-- PostgreSQL database dump complete
--

\unrestrict bZDdamckainmobqjFDwbDirShWKPUdm7A0Y8e239RRaV5HcLBwOo10yg23cGf91

