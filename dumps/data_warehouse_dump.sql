--
-- PostgreSQL database dump
--

\restrict WC4CV95s7eAhbUs93WGnLuh8HhMrVeGE5QsIjC9WnVU2UaTXppvgyIj14Gxe2hf

-- Dumped from database version 14.19 (Homebrew)
-- Dumped by pg_dump version 14.19 (Homebrew)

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
-- Name: customers; Type: TABLE; Schema: public; Owner: AnjaTanja
--

CREATE TABLE public.customers (
    customer_id integer NOT NULL,
    name character varying(100),
    email character varying(100),
    signup_date date
);


ALTER TABLE public.customers OWNER TO "AnjaTanja";

--
-- Name: customers_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: AnjaTanja
--

CREATE SEQUENCE public.customers_customer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.customers_customer_id_seq OWNER TO "AnjaTanja";

--
-- Name: customers_customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: AnjaTanja
--

ALTER SEQUENCE public.customers_customer_id_seq OWNED BY public.customers.customer_id;


--
-- Name: dim_customer; Type: TABLE; Schema: public; Owner: AnjaTanja
--

CREATE TABLE public.dim_customer (
    customer_id integer NOT NULL,
    first_name character varying(50),
    last_name character varying(50),
    email character varying(100),
    city character varying(50),
    country character varying(50)
);


ALTER TABLE public.dim_customer OWNER TO "AnjaTanja";

--
-- Name: dim_customer_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: AnjaTanja
--

CREATE SEQUENCE public.dim_customer_customer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.dim_customer_customer_id_seq OWNER TO "AnjaTanja";

--
-- Name: dim_customer_customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: AnjaTanja
--

ALTER SEQUENCE public.dim_customer_customer_id_seq OWNED BY public.dim_customer.customer_id;


--
-- Name: dim_date; Type: TABLE; Schema: public; Owner: AnjaTanja
--

CREATE TABLE public.dim_date (
    date date,
    year integer,
    month integer,
    day integer,
    quarter integer,
    date_id date NOT NULL
);


ALTER TABLE public.dim_date OWNER TO "AnjaTanja";

--
-- Name: dim_product; Type: TABLE; Schema: public; Owner: AnjaTanja
--

CREATE TABLE public.dim_product (
    product_id integer NOT NULL,
    product_name character varying(100),
    category character varying(50),
    price numeric(10,2)
);


ALTER TABLE public.dim_product OWNER TO "AnjaTanja";

--
-- Name: dim_product_product_id_seq; Type: SEQUENCE; Schema: public; Owner: AnjaTanja
--

CREATE SEQUENCE public.dim_product_product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.dim_product_product_id_seq OWNER TO "AnjaTanja";

--
-- Name: dim_product_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: AnjaTanja
--

ALTER SEQUENCE public.dim_product_product_id_seq OWNED BY public.dim_product.product_id;


--
-- Name: fact_sales; Type: TABLE; Schema: public; Owner: AnjaTanja
--

CREATE TABLE public.fact_sales (
    sales_id integer NOT NULL,
    date_id date,
    customer_id integer,
    product_id integer,
    quantity integer,
    total_amount numeric(10,2)
);


ALTER TABLE public.fact_sales OWNER TO "AnjaTanja";

--
-- Name: fact_sales_sales_id_seq; Type: SEQUENCE; Schema: public; Owner: AnjaTanja
--

CREATE SEQUENCE public.fact_sales_sales_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.fact_sales_sales_id_seq OWNER TO "AnjaTanja";

--
-- Name: fact_sales_sales_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: AnjaTanja
--

ALTER SEQUENCE public.fact_sales_sales_id_seq OWNED BY public.fact_sales.sales_id;


--
-- Name: tmp_customers; Type: TABLE; Schema: public; Owner: AnjaTanja
--

CREATE TABLE public.tmp_customers (
    customer_id integer NOT NULL,
    first_name text,
    last_name text,
    email text,
    city text,
    country text
);


ALTER TABLE public.tmp_customers OWNER TO "AnjaTanja";

--
-- Name: tmp_customers_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: AnjaTanja
--

CREATE SEQUENCE public.tmp_customers_customer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tmp_customers_customer_id_seq OWNER TO "AnjaTanja";

--
-- Name: tmp_customers_customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: AnjaTanja
--

ALTER SEQUENCE public.tmp_customers_customer_id_seq OWNED BY public.tmp_customers.customer_id;


--
-- Name: tmp_products; Type: TABLE; Schema: public; Owner: AnjaTanja
--

CREATE TABLE public.tmp_products (
    product_id integer NOT NULL,
    product_name text,
    category text,
    price numeric
);


ALTER TABLE public.tmp_products OWNER TO "AnjaTanja";

--
-- Name: tmp_products_product_id_seq; Type: SEQUENCE; Schema: public; Owner: AnjaTanja
--

CREATE SEQUENCE public.tmp_products_product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tmp_products_product_id_seq OWNER TO "AnjaTanja";

--
-- Name: tmp_products_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: AnjaTanja
--

ALTER SEQUENCE public.tmp_products_product_id_seq OWNED BY public.tmp_products.product_id;


--
-- Name: customers customer_id; Type: DEFAULT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.customers ALTER COLUMN customer_id SET DEFAULT nextval('public.customers_customer_id_seq'::regclass);


--
-- Name: dim_customer customer_id; Type: DEFAULT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.dim_customer ALTER COLUMN customer_id SET DEFAULT nextval('public.dim_customer_customer_id_seq'::regclass);


--
-- Name: dim_product product_id; Type: DEFAULT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.dim_product ALTER COLUMN product_id SET DEFAULT nextval('public.dim_product_product_id_seq'::regclass);


--
-- Name: fact_sales sales_id; Type: DEFAULT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.fact_sales ALTER COLUMN sales_id SET DEFAULT nextval('public.fact_sales_sales_id_seq'::regclass);


--
-- Name: tmp_customers customer_id; Type: DEFAULT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.tmp_customers ALTER COLUMN customer_id SET DEFAULT nextval('public.tmp_customers_customer_id_seq'::regclass);


--
-- Name: tmp_products product_id; Type: DEFAULT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.tmp_products ALTER COLUMN product_id SET DEFAULT nextval('public.tmp_products_product_id_seq'::regclass);


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: AnjaTanja
--

COPY public.customers (customer_id, name, email, signup_date) FROM stdin;
\.


--
-- Data for Name: dim_customer; Type: TABLE DATA; Schema: public; Owner: AnjaTanja
--

COPY public.dim_customer (customer_id, first_name, last_name, email, city, country) FROM stdin;
1	Anja	Gerstenberg	anja@example.com	Berlin	Germany
2	Anja	Gerstenberg	anja@example.com	Berlin	Germany
3	Max	Mustermann	max@example.com	Hamburg	Germany
4	Lisa	Müller	lisa@example.com	Munich	Germany
5	Tanja	Seifert	tanja.seifert@gmail.com	Koelm	Germany
\.


--
-- Data for Name: dim_date; Type: TABLE DATA; Schema: public; Owner: AnjaTanja
--

COPY public.dim_date (date, year, month, day, quarter, date_id) FROM stdin;
\N	2025	9	17	3	2025-09-17
\N	2025	9	18	3	2025-09-18
\N	2025	9	19	3	2025-09-19
\.


--
-- Data for Name: dim_product; Type: TABLE DATA; Schema: public; Owner: AnjaTanja
--

COPY public.dim_product (product_id, product_name, category, price) FROM stdin;
1	Notebook	Electronics	1200.00
2	Notebook	Electronics	1200.00
3	Kaffeemaschine	Home Appliances	150.00
\.


--
-- Data for Name: fact_sales; Type: TABLE DATA; Schema: public; Owner: AnjaTanja
--

COPY public.fact_sales (sales_id, date_id, customer_id, product_id, quantity, total_amount) FROM stdin;
16	2025-09-17	1	1	2	2400.00
17	2025-09-18	2	2	1	800.00
18	2025-09-19	3	3	1	150.00
\.


--
-- Data for Name: tmp_customers; Type: TABLE DATA; Schema: public; Owner: AnjaTanja
--

COPY public.tmp_customers (customer_id, first_name, last_name, email, city, country) FROM stdin;
1	first_name	last_name	email	city	country
2	Anja	Gerstenberg	anja@example.com	Berlin	Germany
3	Max	Mustermann	max@example.com	Hamburg	Germany
4	Lisa	Müller	lisa@example.com	Munich	Germany
5	Tanja	Seifert	tanja.seifert@gmail.com	Koelm	Germany
\.


--
-- Data for Name: tmp_products; Type: TABLE DATA; Schema: public; Owner: AnjaTanja
--

COPY public.tmp_products (product_id, product_name, category, price) FROM stdin;
1	Notebook	Electronics	1200
2	Smartphone	Electronics	800
3	Kaffeemaschine	Home Appliances	150
\.


--
-- Name: customers_customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: AnjaTanja
--

SELECT pg_catalog.setval('public.customers_customer_id_seq', 1, false);


--
-- Name: dim_customer_customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: AnjaTanja
--

SELECT pg_catalog.setval('public.dim_customer_customer_id_seq', 2, true);


--
-- Name: dim_product_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: AnjaTanja
--

SELECT pg_catalog.setval('public.dim_product_product_id_seq', 2, true);


--
-- Name: fact_sales_sales_id_seq; Type: SEQUENCE SET; Schema: public; Owner: AnjaTanja
--

SELECT pg_catalog.setval('public.fact_sales_sales_id_seq', 18, true);


--
-- Name: tmp_customers_customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: AnjaTanja
--

SELECT pg_catalog.setval('public.tmp_customers_customer_id_seq', 5, true);


--
-- Name: tmp_products_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: AnjaTanja
--

SELECT pg_catalog.setval('public.tmp_products_product_id_seq', 3, true);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (customer_id);


--
-- Name: dim_customer dim_customer_pkey; Type: CONSTRAINT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.dim_customer
    ADD CONSTRAINT dim_customer_pkey PRIMARY KEY (customer_id);


--
-- Name: dim_date dim_date_pkey; Type: CONSTRAINT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.dim_date
    ADD CONSTRAINT dim_date_pkey PRIMARY KEY (date_id);


--
-- Name: dim_product dim_product_pkey; Type: CONSTRAINT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.dim_product
    ADD CONSTRAINT dim_product_pkey PRIMARY KEY (product_id);


--
-- Name: fact_sales fact_sales_pkey; Type: CONSTRAINT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_pkey PRIMARY KEY (sales_id);


--
-- Name: tmp_customers tmp_customers_pkey; Type: CONSTRAINT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.tmp_customers
    ADD CONSTRAINT tmp_customers_pkey PRIMARY KEY (customer_id);


--
-- Name: tmp_products tmp_products_pkey; Type: CONSTRAINT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.tmp_products
    ADD CONSTRAINT tmp_products_pkey PRIMARY KEY (product_id);


--
-- Name: fact_sales fact_sales_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.dim_customer(customer_id);


--
-- Name: fact_sales fact_sales_date_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_date_id_fkey FOREIGN KEY (date_id) REFERENCES public.dim_date(date_id);


--
-- Name: fact_sales fact_sales_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: AnjaTanja
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.dim_product(product_id);


--
-- PostgreSQL database dump complete
--

\unrestrict WC4CV95s7eAhbUs93WGnLuh8HhMrVeGE5QsIjC9WnVU2UaTXppvgyIj14Gxe2hf

