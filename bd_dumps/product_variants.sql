--
-- PostgreSQL database dump
--

\restrict JRAxfN8SxCZNUjm25ROtNc7hjF9EMY2orkBvZH2hZonIErg2Hiz0gFuxXPY9QVC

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
-- Data for Name: product_variants; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product_variants (id, product_id, color_name, color_hex, name, sku, sort_order, is_primary) FROM stdin;
a4444444-0000-0000-0000-000000000001	22222222-2222-2222-2222-000000000001	Пшеничний	#D4A853	TB-6INCH-WHT/WHEAT	TB-6INCH-WHT	0	f
a6666666-0000-0000-0000-000000000001	22222222-2222-2222-2222-000000000003	Каштановий	#954535	UGG-CLS-S-CHT/CHESTNUT	UGG-CLS-S-CHT	0	f
a7777777-0000-0000-0000-000000000001	33333333-3333-3333-3333-000000000001	Бежевий	#F5F0E8	BRK-AZ-BEG/BEIGE	BRK-AZ-BEG	0	f
a7777777-0000-0000-0000-000000000002	33333333-3333-3333-3333-000000000001	Чорний	#111111	BRK-AZ-BLK/BLACK	BRK-AZ-BLK	0	f
a8888888-0000-0000-0000-000000000001	33333333-3333-3333-3333-000000000002	Синій/Жовтий	#0057B7	HV-BRL-BLU/BLUE YELLOW	HV-BRL-BLU	0	f
a9999999-0000-0000-0000-000000000001	33333333-3333-3333-3333-000000000003	Чорний	#111111	CR-CLS-BLK/BLACK	CR-CLS-BLK	0	f
a9999999-0000-0000-0000-000000000002	33333333-3333-3333-3333-000000000003	Білий	#FFFFFF	CR-CLS-WHT/WHITE	CR-CLS-WHT	0	f
41400c9b-0822-4234-9c3d-9c07cdead473	bdf0c8ea-7a90-47de-ad66-5c1b38cb4363	\N	\N	Новий варіант	\N	0	f
6be21a58-6046-4450-bd10-98838530f15a	ed156b20-647c-4348-8b7d-fdab4903cdd6	\N	\N	чорні	08661-12	0	f
7b53f158-5f52-4ae7-b719-737a5b6b2c2d	c1e0a395-bc20-4c90-882d-c58fad3fe884	\N	\N	black	\N	0	f
ef5e272b-58e6-47d4-aa27-dbeffcf4d278	1516638b-c513-4538-9dd6-d4637e9181b5	\N	\N	ssss	\N	0	f
a5555555-0000-0000-0000-000000000001	22222222-2222-2222-2222-000000000002	Чорний	#111111	DM-1460-BLK/BLACK	DM-1460-BLK	0	t
a5555555-0000-0000-0000-000000000002	22222222-2222-2222-2222-000000000002	Вишневий	#800020	DM-1460-CHR/CHERRY RED	DM-1460-CHR	1	f
\.


--
-- PostgreSQL database dump complete
--

\unrestrict JRAxfN8SxCZNUjm25ROtNc7hjF9EMY2orkBvZH2hZonIErg2Hiz0gFuxXPY9QVC

