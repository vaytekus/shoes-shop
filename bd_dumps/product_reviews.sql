--
-- PostgreSQL database dump
--

\restrict Qg97Kxbqvz2Pl6qaR32UqsDwJM13wQk0UW6hrsIgoCVpYCpFOxicBd3GT6ELUvj

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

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

--
-- Data for Name: product_reviews; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product_reviews (id, product_id, customer_id, customer_name, rating, text, created_at, updated_at, status) FROM stdin;
70a5e233-b8ca-4e34-a669-c4f72cadccc7	22222222-2222-2222-2222-000000000001	0c3a3cab-22ad-467f-b431-480387510f2a	Artem Vaitekus	5	best shoes!	2026-11-11 19:06:27.313803+00	-infinity	1
c7dcd1f0-79e0-4c70-8050-be0b1dd235d0	22222222-2222-2222-2222-000000000001	f28070ce-eb29-4b38-910a-c9b731086237	admin_test admin_test	5	best shoes 2	2026-11-11 19:13:24.252114+00	-infinity	1
\.


--
-- PostgreSQL database dump complete
--

\unrestrict Qg97Kxbqvz2Pl6qaR32UqsDwJM13wQk0UW6hrsIgoCVpYCpFOxicBd3GT6ELUvj

