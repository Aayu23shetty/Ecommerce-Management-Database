--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

-- Started on 2026-06-25 21:28:32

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
-- TOC entry 226 (class 1259 OID 24775)
-- Name: cart; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cart (
    cart_id integer NOT NULL,
    customer_id integer,
    product_id integer,
    quantity integer NOT NULL,
    CONSTRAINT cart_quantity_check CHECK ((quantity > 0))
);


ALTER TABLE public.cart OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 24774)
-- Name: cart_cart_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cart_cart_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cart_cart_id_seq OWNER TO postgres;

--
-- TOC entry 4928 (class 0 OID 0)
-- Dependencies: 225
-- Name: cart_cart_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cart_cart_id_seq OWNED BY public.cart.cart_id;


--
-- TOC entry 220 (class 1259 OID 24704)
-- Name: category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category (
    category_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text
);


ALTER TABLE public.category OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 24703)
-- Name: category_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.category_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.category_category_id_seq OWNER TO postgres;

--
-- TOC entry 4929 (class 0 OID 0)
-- Dependencies: 219
-- Name: category_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.category_category_id_seq OWNED BY public.category.category_id;


--
-- TOC entry 218 (class 1259 OID 24693)
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    customer_id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    phone character varying(15),
    address text
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 24692)
-- Name: customer_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customer_customer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customer_customer_id_seq OWNER TO postgres;

--
-- TOC entry 4930 (class 0 OID 0)
-- Dependencies: 217
-- Name: customer_customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customer_customer_id_seq OWNED BY public.customer.customer_id;


--
-- TOC entry 224 (class 1259 OID 24729)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    customer_id integer,
    total_amount numeric(10,2) NOT NULL,
    status character varying(50) DEFAULT 'Pending'::character varying
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 24802)
-- Name: order_summary; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.order_summary AS
 SELECT c.customer_id,
    c.name AS customer_name,
    o.order_id,
    o.total_amount,
    o.status
   FROM (public.orders o
     JOIN public.customer c ON ((o.customer_id = c.customer_id)));


ALTER VIEW public.order_summary OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 24728)
-- Name: orders_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_order_id_seq OWNER TO postgres;

--
-- TOC entry 4931 (class 0 OID 0)
-- Dependencies: 223
-- Name: orders_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_order_id_seq OWNED BY public.orders.order_id;


--
-- TOC entry 230 (class 1259 OID 24816)
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    payment_id integer NOT NULL,
    order_id integer,
    payment_method character varying(50) NOT NULL,
    amount numeric(10,2) NOT NULL,
    status character varying(50) DEFAULT 'Pending'::character varying
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 24815)
-- Name: payment_payment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_payment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_payment_id_seq OWNER TO postgres;

--
-- TOC entry 4932 (class 0 OID 0)
-- Dependencies: 229
-- Name: payment_payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_payment_id_seq OWNED BY public.payment.payment_id;


--
-- TOC entry 222 (class 1259 OID 24715)
-- Name: product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product (
    product_id integer NOT NULL,
    name character varying(150) NOT NULL,
    details text,
    price numeric(10,2) NOT NULL,
    stock integer NOT NULL,
    category_id integer,
    rating numeric(2,1),
    CONSTRAINT product_rating_check CHECK (((rating >= (0)::numeric) AND (rating <= (5)::numeric)))
);


ALTER TABLE public.product OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 24806)
-- Name: product_info; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.product_info AS
 SELECT p.product_id,
    p.name AS product_name,
    p.price,
    p.stock,
    c.name AS category_name
   FROM (public.product p
     JOIN public.category c ON ((p.category_id = c.category_id)));


ALTER VIEW public.product_info OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 24714)
-- Name: product_product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_product_id_seq OWNER TO postgres;

--
-- TOC entry 4934 (class 0 OID 0)
-- Dependencies: 221
-- Name: product_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_product_id_seq OWNED BY public.product.product_id;


--
-- TOC entry 4733 (class 2604 OID 24778)
-- Name: cart cart_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart ALTER COLUMN cart_id SET DEFAULT nextval('public.cart_cart_id_seq'::regclass);


--
-- TOC entry 4729 (class 2604 OID 24707)
-- Name: category category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category ALTER COLUMN category_id SET DEFAULT nextval('public.category_category_id_seq'::regclass);


--
-- TOC entry 4728 (class 2604 OID 24696)
-- Name: customer customer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer ALTER COLUMN customer_id SET DEFAULT nextval('public.customer_customer_id_seq'::regclass);


--
-- TOC entry 4731 (class 2604 OID 24732)
-- Name: orders order_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN order_id SET DEFAULT nextval('public.orders_order_id_seq'::regclass);


--
-- TOC entry 4734 (class 2604 OID 24819)
-- Name: payment payment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment ALTER COLUMN payment_id SET DEFAULT nextval('public.payment_payment_id_seq'::regclass);


--
-- TOC entry 4730 (class 2604 OID 24718)
-- Name: product product_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product ALTER COLUMN product_id SET DEFAULT nextval('public.product_product_id_seq'::regclass);


--
-- TOC entry 4920 (class 0 OID 24775)
-- Dependencies: 226
-- Data for Name: cart; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cart (cart_id, customer_id, product_id, quantity) FROM stdin;
1	1	1	1
2	2	2	1
3	3	3	2
4	4	4	1
5	5	5	1
6	6	6	1
7	7	7	2
8	8	8	1
9	9	9	2
10	10	10	1
11	11	3	3
12	12	5	1
13	13	7	2
14	14	9	1
15	15	10	2
\.


--
-- TOC entry 4914 (class 0 OID 24704)
-- Dependencies: 220
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.category (category_id, name, description) FROM stdin;
1	Electronics	Gadgets and electronic items
2	Clothing	Men and Women clothing
3	Home Appliances	Appliances for home use
4	Books	Educational and fictional books
5	Footwear	Shoes, sandals, and sneakers
\.


--
-- TOC entry 4912 (class 0 OID 24693)
-- Dependencies: 218
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (customer_id, name, email, phone, address) FROM stdin;
1	Rahul Sharma	rahul.sharma@example.com	9876543210	Mumbai, Maharashtra
2	Priya Verma	priya.verma@example.com	8765432109	Delhi, India
3	Amit Singh	amit.singh@example.com	9988776655	Bangalore, Karnataka
4	Neha Agarwal	neha.agarwal@example.com	9090909090	Kolkata, West Bengal
6	Sanjay Rao	sanjay.rao@example.com	9345678123	Hyderabad, Telangana
7	Meera Iyer	meera.iyer@example.com	9456781234	Chennai, Tamil Nadu
8	Ankit Tiwari	ankit.tiwari@example.com	9567894321	Lucknow, Uttar Pradesh
9	Deepika Joshi	deepika.joshi@example.com	9654321876	Jaipur, Rajasthan
10	Ravi Malhotra	ravi.malhotra@example.com	9876123456	Pune, Maharashtra
11	Kiran Bhat	kiran.bhat@example.com	9087654321	Goa, India
12	Sneha Deshmukh	sneha.deshmukh@example.com	9765432198	Nagpur, Maharashtra
13	Arjun Mehta	arjun.mehta@example.com	9876512345	Surat, Gujarat
14	Divya Nair	divya.nair@example.com	9321456789	Kochi, Kerala
15	Harish Reddy	harish.reddy@example.com	9213456789	Visakhapatnam, Andhra Pradesh
16	Suresh Kumar	suresh.kumar@example.com	9876543211	Chennai, Tamil Nadu
5	Vikram Patel	vikram.patel@example.com	9123456780	Ahmedabad, Gujarat
22	Akash Gupta	akash.gupta@example.com	9898989898	Mumbai, Maharashtra
\.


--
-- TOC entry 4918 (class 0 OID 24729)
-- Dependencies: 224
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (order_id, customer_id, total_amount, status) FROM stdin;
2	2	55999.00	Pending
3	3	799.00	Shipped
4	4	2499.00	Delivered
5	5	32999.00	Cancelled
6	6	5999.00	Processing
8	8	699.00	Delivered
9	9	4999.00	Shipped
10	10	55999.00	Processing
11	11	32999.00	Pending
13	13	2499.00	Shipped
14	14	3799.00	Delivered
15	15	5999.00	Cancelled
16	1	5000.00	Processing
\.


--
-- TOC entry 4922 (class 0 OID 24816)
-- Dependencies: 230
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment (payment_id, order_id, payment_method, amount, status) FROM stdin;
\.


--
-- TOC entry 4916 (class 0 OID 24715)
-- Dependencies: 222
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product (product_id, name, details, price, stock, category_id, rating) FROM stdin;
1	iPhone 15	Latest Apple smartphone	87998.90	10	1	\N
2	Samsung LED TV	55-inch 4K Smart TV	61598.90	5	1	\N
3	Men's T-Shirt	Cotton round-neck T-shirt	878.90	50	2	\N
4	Women's Saree	Silk saree with embroidery	2748.90	20	2	\N
5	Refrigerator	Double door fridge	36298.90	8	3	\N
6	Washing Machine	Fully automatic washing machine	26398.90	6	3	\N
7	Physics Textbook	Class 12 CBSE Physics	768.90	100	4	\N
8	Harry Potter Book Set	Complete 7-book series	6598.90	15	4	\N
9	Nike Running Shoes	High-performance running shoes	5498.90	30	5	\N
10	Adidas Sneakers	Casual sneakers for daily wear	4178.90	25	5	\N
\.


--
-- TOC entry 4935 (class 0 OID 0)
-- Dependencies: 225
-- Name: cart_cart_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cart_cart_id_seq', 15, true);


--
-- TOC entry 4936 (class 0 OID 0)
-- Dependencies: 219
-- Name: category_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.category_category_id_seq', 5, true);


--
-- TOC entry 4937 (class 0 OID 0)
-- Dependencies: 217
-- Name: customer_customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customer_customer_id_seq', 23, true);


--
-- TOC entry 4938 (class 0 OID 0)
-- Dependencies: 223
-- Name: orders_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_order_id_seq', 16, true);


--
-- TOC entry 4939 (class 0 OID 0)
-- Dependencies: 229
-- Name: payment_payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_payment_id_seq', 30, true);


--
-- TOC entry 4940 (class 0 OID 0)
-- Dependencies: 221
-- Name: product_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_product_id_seq', 10, true);


--
-- TOC entry 4754 (class 2606 OID 24783)
-- Name: cart cart_customer_id_product_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart
    ADD CONSTRAINT cart_customer_id_product_id_key UNIQUE (customer_id, product_id);


--
-- TOC entry 4756 (class 2606 OID 24781)
-- Name: cart cart_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart
    ADD CONSTRAINT cart_pkey PRIMARY KEY (cart_id);


--
-- TOC entry 4746 (class 2606 OID 24713)
-- Name: category category_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_name_key UNIQUE (name);


--
-- TOC entry 4748 (class 2606 OID 24711)
-- Name: category category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (category_id);


--
-- TOC entry 4739 (class 2606 OID 24702)
-- Name: customer customer_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_email_key UNIQUE (email);


--
-- TOC entry 4741 (class 2606 OID 24700)
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (customer_id);


--
-- TOC entry 4752 (class 2606 OID 24735)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- TOC entry 4758 (class 2606 OID 24822)
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (payment_id);


--
-- TOC entry 4750 (class 2606 OID 24722)
-- Name: product product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_pkey PRIMARY KEY (product_id);


--
-- TOC entry 4744 (class 2606 OID 24801)
-- Name: customer unique_customer_phone; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT unique_customer_phone UNIQUE (phone);


--
-- TOC entry 4742 (class 1259 OID 24812)
-- Name: idx_customer_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_customer_email ON public.customer USING btree (email);


--
-- TOC entry 4761 (class 2606 OID 24784)
-- Name: cart cart_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart
    ADD CONSTRAINT cart_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customer(customer_id) ON DELETE CASCADE;


--
-- TOC entry 4762 (class 2606 OID 24789)
-- Name: cart cart_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart
    ADD CONSTRAINT cart_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.product(product_id) ON DELETE CASCADE;


--
-- TOC entry 4760 (class 2606 OID 24736)
-- Name: orders orders_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customer(customer_id) ON DELETE CASCADE;


--
-- TOC entry 4763 (class 2606 OID 24823)
-- Name: payment payment_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id) ON DELETE CASCADE;


--
-- TOC entry 4759 (class 2606 OID 24723)
-- Name: product product_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.category(category_id) ON DELETE SET NULL;


--
-- TOC entry 4933 (class 0 OID 0)
-- Dependencies: 222
-- Name: TABLE product; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.product TO read_only_user;


-- Completed on 2026-06-25 21:28:33

--
-- PostgreSQL database dump complete
--

