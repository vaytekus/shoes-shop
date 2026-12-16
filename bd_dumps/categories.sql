--
-- PostgreSQL database dump
--

\restrict HWffF8CsXPYou8bIgbT38Ny0bhOCDsw1pLP5AG4u9MesHzrQLnevyU2Jsz4eLGN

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
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.categories (id, name, section) FROM stdin;
15b497cc-a662-468a-8d7f-880eaa609949	Boots	men
2b51cb8f-84c8-4440-a21b-98c36fbe31b5	Sandals	men
d8c32811-573d-48da-8e5c-f289f31ab8f9	Sneakers	men
7c49c704-45d4-464d-a9aa-6a2dd62797fb	Boots	women
c8c24f2c-6b5d-43d6-bb92-0dc320f9b817	Sandals	women
251e9275-9d48-446b-a091-83c4bf25e237	Loafers	men
\.


--
-- PostgreSQL database dump complete
--

\unrestrict HWffF8CsXPYou8bIgbT38Ny0bhOCDsw1pLP5AG4u9MesHzrQLnevyU2Jsz4eLGN

