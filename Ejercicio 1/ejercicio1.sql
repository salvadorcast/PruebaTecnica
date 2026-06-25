--
-- PostgreSQL database dump
--

\restrict Uupt01rGkxedboDxCPAoCaJyzQzRFPIMTOaax5uOZuEfVuOZk5cYWJof32RKoOX

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-25 13:17:06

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
-- TOC entry 220 (class 1259 OID 16390)
-- Name: clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clientes (
    id_cliente integer NOT NULL,
    nombre character varying(100) NOT NULL,
    apellido character varying(100) NOT NULL,
    email character varying(150) NOT NULL,
    telefono character varying(20),
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.clientes OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16389)
-- Name: clientes_id_cliente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clientes_id_cliente_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clientes_id_cliente_seq OWNER TO postgres;

--
-- TOC entry 4963 (class 0 OID 0)
-- Dependencies: 219
-- Name: clientes_id_cliente_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clientes_id_cliente_seq OWNED BY public.clientes.id_cliente;


--
-- TOC entry 224 (class 1259 OID 16428)
-- Name: conceptos_pago; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.conceptos_pago (
    id_concepto integer NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion character varying(255)
);


ALTER TABLE public.conceptos_pago OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16427)
-- Name: conceptos_pago_id_concepto_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.conceptos_pago_id_concepto_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.conceptos_pago_id_concepto_seq OWNER TO postgres;

--
-- TOC entry 4964 (class 0 OID 0)
-- Dependencies: 223
-- Name: conceptos_pago_id_concepto_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.conceptos_pago_id_concepto_seq OWNED BY public.conceptos_pago.id_concepto;


--
-- TOC entry 222 (class 1259 OID 16405)
-- Name: cuentas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cuentas (
    id_cuenta integer NOT NULL,
    id_cliente integer NOT NULL,
    numero_cuenta character varying(20) NOT NULL,
    saldo numeric(15,2) DEFAULT 0 NOT NULL,
    estado character varying(20) DEFAULT 'ACTIVA'::character varying NOT NULL,
    fecha_apertura timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.cuentas OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16404)
-- Name: cuentas_id_cuenta_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cuentas_id_cuenta_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cuentas_id_cuenta_seq OWNER TO postgres;

--
-- TOC entry 4965 (class 0 OID 0)
-- Dependencies: 221
-- Name: cuentas_id_cuenta_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cuentas_id_cuenta_seq OWNED BY public.cuentas.id_cuenta;


--
-- TOC entry 226 (class 1259 OID 16439)
-- Name: transacciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.transacciones (
    id_transaccion bigint NOT NULL,
    id_cuenta integer NOT NULL,
    id_concepto integer NOT NULL,
    tipo character varying(20) NOT NULL,
    monto numeric(15,2) NOT NULL,
    referencia character varying(100),
    fecha_transaccion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_monto_positivo CHECK ((monto > (0)::numeric)),
    CONSTRAINT chk_tipo_transaccion CHECK (((tipo)::text = ANY ((ARRAY['DEPOSITO'::character varying, 'RETIRO'::character varying, 'TRANSFERENCIA'::character varying])::text[])))
);


ALTER TABLE public.transacciones OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16438)
-- Name: transacciones_id_transaccion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.transacciones_id_transaccion_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.transacciones_id_transaccion_seq OWNER TO postgres;

--
-- TOC entry 4966 (class 0 OID 0)
-- Dependencies: 225
-- Name: transacciones_id_transaccion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.transacciones_id_transaccion_seq OWNED BY public.transacciones.id_transaccion;


--
-- TOC entry 4770 (class 2604 OID 16393)
-- Name: clientes id_cliente; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes ALTER COLUMN id_cliente SET DEFAULT nextval('public.clientes_id_cliente_seq'::regclass);


--
-- TOC entry 4776 (class 2604 OID 16431)
-- Name: conceptos_pago id_concepto; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conceptos_pago ALTER COLUMN id_concepto SET DEFAULT nextval('public.conceptos_pago_id_concepto_seq'::regclass);


--
-- TOC entry 4772 (class 2604 OID 16408)
-- Name: cuentas id_cuenta; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cuentas ALTER COLUMN id_cuenta SET DEFAULT nextval('public.cuentas_id_cuenta_seq'::regclass);


--
-- TOC entry 4777 (class 2604 OID 16442)
-- Name: transacciones id_transaccion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.transacciones ALTER COLUMN id_transaccion SET DEFAULT nextval('public.transacciones_id_transaccion_seq'::regclass);


--
-- TOC entry 4951 (class 0 OID 16390)
-- Dependencies: 220
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clientes (id_cliente, nombre, apellido, email, telefono, fecha_registro) FROM stdin;
\.


--
-- TOC entry 4955 (class 0 OID 16428)
-- Dependencies: 224
-- Data for Name: conceptos_pago; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.conceptos_pago (id_concepto, nombre, descripcion) FROM stdin;
\.


--
-- TOC entry 4953 (class 0 OID 16405)
-- Dependencies: 222
-- Data for Name: cuentas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cuentas (id_cuenta, id_cliente, numero_cuenta, saldo, estado, fecha_apertura) FROM stdin;
\.


--
-- TOC entry 4957 (class 0 OID 16439)
-- Dependencies: 226
-- Data for Name: transacciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.transacciones (id_transaccion, id_cuenta, id_concepto, tipo, monto, referencia, fecha_transaccion) FROM stdin;
\.


--
-- TOC entry 4967 (class 0 OID 0)
-- Dependencies: 219
-- Name: clientes_id_cliente_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clientes_id_cliente_seq', 1, false);


--
-- TOC entry 4968 (class 0 OID 0)
-- Dependencies: 223
-- Name: conceptos_pago_id_concepto_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.conceptos_pago_id_concepto_seq', 1, false);


--
-- TOC entry 4969 (class 0 OID 0)
-- Dependencies: 221
-- Name: cuentas_id_cuenta_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cuentas_id_cuenta_seq', 1, false);


--
-- TOC entry 4970 (class 0 OID 0)
-- Dependencies: 225
-- Name: transacciones_id_transaccion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.transacciones_id_transaccion_seq', 1, false);


--
-- TOC entry 4782 (class 2606 OID 16403)
-- Name: clientes clientes_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_email_key UNIQUE (email);


--
-- TOC entry 4784 (class 2606 OID 16401)
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (id_cliente);


--
-- TOC entry 4792 (class 2606 OID 16437)
-- Name: conceptos_pago conceptos_pago_nombre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conceptos_pago
    ADD CONSTRAINT conceptos_pago_nombre_key UNIQUE (nombre);


--
-- TOC entry 4794 (class 2606 OID 16435)
-- Name: conceptos_pago conceptos_pago_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conceptos_pago
    ADD CONSTRAINT conceptos_pago_pkey PRIMARY KEY (id_concepto);


--
-- TOC entry 4787 (class 2606 OID 16421)
-- Name: cuentas cuentas_numero_cuenta_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cuentas
    ADD CONSTRAINT cuentas_numero_cuenta_key UNIQUE (numero_cuenta);


--
-- TOC entry 4789 (class 2606 OID 16419)
-- Name: cuentas cuentas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cuentas
    ADD CONSTRAINT cuentas_pkey PRIMARY KEY (id_cuenta);


--
-- TOC entry 4799 (class 2606 OID 16453)
-- Name: transacciones transacciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.transacciones
    ADD CONSTRAINT transacciones_pkey PRIMARY KEY (id_transaccion);


--
-- TOC entry 4785 (class 1259 OID 16468)
-- Name: idx_clientes_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_clientes_email ON public.clientes USING btree (email);


--
-- TOC entry 4790 (class 1259 OID 16464)
-- Name: idx_cuentas_cliente; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_cuentas_cliente ON public.cuentas USING btree (id_cliente);


--
-- TOC entry 4795 (class 1259 OID 16467)
-- Name: idx_transacciones_concepto; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_transacciones_concepto ON public.transacciones USING btree (id_concepto);


--
-- TOC entry 4796 (class 1259 OID 16465)
-- Name: idx_transacciones_cuenta; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_transacciones_cuenta ON public.transacciones USING btree (id_cuenta);


--
-- TOC entry 4797 (class 1259 OID 16466)
-- Name: idx_transacciones_fecha; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_transacciones_fecha ON public.transacciones USING btree (fecha_transaccion);


--
-- TOC entry 4800 (class 2606 OID 16422)
-- Name: cuentas fk_cuentas_cliente; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cuentas
    ADD CONSTRAINT fk_cuentas_cliente FOREIGN KEY (id_cliente) REFERENCES public.clientes(id_cliente) ON DELETE RESTRICT;


--
-- TOC entry 4801 (class 2606 OID 16459)
-- Name: transacciones fk_transaccion_concepto; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.transacciones
    ADD CONSTRAINT fk_transaccion_concepto FOREIGN KEY (id_concepto) REFERENCES public.conceptos_pago(id_concepto) ON DELETE RESTRICT;


--
-- TOC entry 4802 (class 2606 OID 16454)
-- Name: transacciones fk_transaccion_cuenta; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.transacciones
    ADD CONSTRAINT fk_transaccion_cuenta FOREIGN KEY (id_cuenta) REFERENCES public.cuentas(id_cuenta) ON DELETE RESTRICT;


-- Completed on 2026-06-25 13:17:07

--
-- PostgreSQL database dump complete
--

\unrestrict Uupt01rGkxedboDxCPAoCaJyzQzRFPIMTOaax5uOZuEfVuOZk5cYWJof32RKoOX

