--
-- PostgreSQL database dump
--

\restrict Qy3yoLbk5p4q4foLyQW7GfjchM2dVUdy09VPbrKBY7i5niryARpjyiggjwobdNp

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: __EFMigrationsHistory; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."__EFMigrationsHistory" (
    migration_id character varying(150) NOT NULL,
    product_version character varying(32) NOT NULL
);


--
-- Name: categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.categories (
    id uuid NOT NULL,
    name text NOT NULL,
    section text
);


--
-- Name: product_images; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_images (
    id uuid NOT NULL,
    variant_id uuid NOT NULL,
    url text NOT NULL,
    sort_order integer NOT NULL
);


--
-- Name: product_reviews; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_reviews (
    id uuid NOT NULL,
    product_id uuid NOT NULL,
    customer_id text NOT NULL,
    customer_name text NOT NULL,
    rating integer NOT NULL,
    text text NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    status integer NOT NULL
);


--
-- Name: product_sizes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_sizes (
    id uuid NOT NULL,
    variant_id uuid NOT NULL,
    size text NOT NULL,
    stock_quantity integer NOT NULL
);


--
-- Name: product_variants; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_variants (
    id uuid NOT NULL,
    product_id uuid NOT NULL,
    color_name text,
    color_hex text,
    name text DEFAULT ''::text NOT NULL,
    sku text,
    sort_order integer DEFAULT 0 NOT NULL,
    is_primary boolean DEFAULT false NOT NULL
);


--
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    id uuid NOT NULL,
    name text NOT NULL,
    description text NOT NULL,
    price numeric NOT NULL,
    brand text,
    sku text,
    discount_percent integer,
    is_new boolean NOT NULL,
    upper_material text,
    lining_material text,
    insole_material text,
    sole_material text,
    width text,
    season text,
    heel_height text,
    purpose text,
    style text,
    brand_country text,
    manufacture_country text,
    category_id uuid,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    section text,
    model_name text
);


--
-- Data for Name: __EFMigrationsHistory; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."__EFMigrationsHistory" (migration_id, product_version) FROM stdin;
20261016160816_Initial	10.0.12
20261019133243_AddVariantSku	10.0.12
20261019151645_AddProductGender	10.0.12
20261020145043_MakeColorNameNullable	10.0.12
20261021132635_AddSectionTorepository	10.0.12
20261021133101_RenameGenderToSectionOnProduct	10.0.12
20261026153133_AddSortOrderToVariant	10.0.12
20261030174910_AddVariantPrimary	10.0.12
20261111181723_AppProductReview	10.0.12
20261118172210_AddModelNameToProduct	10.0.12
\.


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
-- Data for Name: product_images; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product_images (id, variant_id, url, sort_order) FROM stdin;
2496d3f9-efd1-483e-95a0-3eec9783979e	ef5e272b-58e6-47d4-aa27-dbeffcf4d278	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/unknown-test-shoes/bc02ed84-45da-42ab-82d6-c8014650067f.jpg	0
162e043a-21f0-4570-b502-d8e054001b6a	a6666666-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/b22fda8c-1cc7-4e5b-a48f-28f2838071d5.jpg	1
3cbae063-405b-4687-a333-7ec6fd7c92c5	a6666666-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/cb20085c-3fd3-4f17-8f94-29eb4e6a64b9.jpg	2
66b0dc48-60d1-4971-a4bc-95f618b29c4b	a6666666-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/9bf0269b-120a-42d5-865e-bff68184143f.jpg	4
b1b84580-41d6-4628-a69c-fff465518e89	a6666666-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2e29b5cf-1ef2-40a4-926e-687cd2319dcd.jpg	0
c06e4737-ec53-4a0a-9535-01d5c1db387f	a6666666-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/97409216-4b4f-4b3b-aa60-8fe02a47a4a5.jpg	3
30c2c13a-d798-4391-8c7d-992a5c5c5b4a	a7777777-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/bc2c16b6-c57e-431f-82c1-39592d48fef3.jpg	0
31697360-937c-478a-b8da-bbbb255a7492	a7777777-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/5fd8f102-3586-4bf7-9a77-22d242c582e6.jpg	4
afa590f9-c6e4-4090-bcf8-14f29dd1d27b	a7777777-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/ce6dbc8e-d586-4a6b-9d49-69df80a47c9e.jpg	2
d9647400-9fae-4ebb-b1cd-4ec1135053c7	a7777777-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/ddb07204-521f-4503-bfc8-1749a9370dbf.jpg	1
f53e3ce0-171c-4cea-b590-d567fa6ffb06	a7777777-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/d33efd07-e2b6-4d00-965e-d0713dd71a72.jpg	3
1c87e77c-f4b3-4e9d-8c91-f3902ce07d42	a7777777-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/ba0297b9-3253-4514-a9ee-ce44ef0dc9cc.jpg	3
1d0b44e3-3932-4d4d-afb7-e43ed7d97b3d	a7777777-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/fc2ccebd-c94b-4def-b3ec-50941fff6270.jpg	4
386cbb0d-bc90-41e4-823a-47b93ac2faea	a7777777-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/9b659c49-0976-41b1-a010-8b2d8a46e0a2.jpg	1
40fdde07-6eaa-4397-adfa-2a6f7a0dfb3d	a7777777-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/f6fa49a2-514d-4cbe-b275-1f8cd93bbc6c.jpg	0
576972d8-51dd-454e-8ef2-a0becc59142c	a7777777-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/782ea3c5-fc1f-4f39-a285-d03063d4d674.jpg	2
526d50cc-054d-4408-9373-dd105d560338	a8888888-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2d6b668e-c69a-4a83-91c6-9a5595c44791.jpg	3
5dc98b56-5854-493d-8ba3-38c7258a0776	a8888888-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/9ab53061-d933-4195-a81b-2a1913eb1f25.jpg	2
7db73125-5c05-4232-b246-f0d58f9939a5	a8888888-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/777513c8-6d56-4785-9e01-40352ef2178a.jpg	1
f8edfb55-64ec-4751-a3ef-b2ab1691f029	a8888888-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/406c424f-687f-424a-b53b-68eb64294cbc.jpg	0
394c160a-7697-487e-85c1-f4c19179c2ca	a9999999-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/6b75f649-307a-4633-8938-738c6acc46f1.jpg	1
3b39cf19-a161-470f-b7db-8c02e536add8	a9999999-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/7bbdd2e2-16b8-4303-8a51-eb8cea0b42cf.jpg	0
52b1750f-711f-460d-99f6-9d5c84631500	a9999999-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/8f68b543-46ae-4671-bc42-5b0cd64ea6f8.jpg	3
7063551f-d00d-4626-9cda-95f55f3f25f9	a9999999-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/9bab0aee-deda-4d20-8d35-0e2fbf9ce8b2.jpg	2
d34fecc1-16cb-4b26-901c-57afa651adf8	a9999999-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/b500b74d-77f2-4a32-80a7-000543e53db0.jpg	4
1b65ae08-9933-42ee-84dd-b45c1ce6507b	a9999999-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/b72d2b08-d681-4db1-9540-da1e49d77786.jpg	3
4b9488de-57c3-4fad-92b0-afb9067881f8	a9999999-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/44529e21-68cc-4a9a-8600-77ec2f1a95e2.jpg	1
61a522fc-fddc-4cc9-bbae-255224ba5a53	a9999999-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/f021b710-68b2-4791-8573-7c02ff8111e3.jpg	0
9288f4a9-4f31-42df-9119-8501e11b0c7f	a9999999-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/1d6cbdd3-5f3a-4a01-bde9-650499d9e3ce.jpg	4
f766895c-2266-4fbd-868b-ffd39ed0656c	a9999999-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/59059a65-643c-4452-9d7d-b4ecbbe5ed68.jpg	2
7f9d8771-fcd6-45ba-981d-9e19db62ad31	41400c9b-0822-4234-9c3d-9c07cdead473	https://shoephotos.blob.core.windows.net/product-images/b83d12a7-5280-4085-af19-1e35af1f0d48.jpg	2
bb82c4ef-1423-442f-871a-7e7622bd48d9	41400c9b-0822-4234-9c3d-9c07cdead473	https://shoephotos.blob.core.windows.net/product-images/9d8ace52-52bb-4b07-96df-a286c6f99d64.jpg	3
dc351b49-85c3-4886-9da4-d9f12c1abd54	41400c9b-0822-4234-9c3d-9c07cdead473	https://shoephotos.blob.core.windows.net/product-images/6bf24472-0363-4e3e-a6c8-5e34f21318ee.jpg	0
fa524d58-6c78-49f5-97df-a6a351bea33f	41400c9b-0822-4234-9c3d-9c07cdead473	https://shoephotos.blob.core.windows.net/product-images/6788add3-9231-437c-8d55-87102a18f31c.jpg	1
11c22189-6f5f-4af0-b8c9-7a1d90df582b	6be21a58-6046-4450-bd10-98838530f15a	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/sneakers/rieker-rieker-08661-12/692fdf19-31aa-4644-91a4-986f1d251a82.jpg	0
65917f0f-e62b-4b24-85d1-840373e175ce	6be21a58-6046-4450-bd10-98838530f15a	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/sneakers/rieker-rieker-08661-12/60af4e19-582e-4a10-b3b0-d9d019400947.jpg	2
a26ea3ff-4dc3-4398-b563-96f32df5a044	6be21a58-6046-4450-bd10-98838530f15a	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/sneakers/rieker-rieker-08661-12/7440b953-fe1b-4fd6-8dfd-f53b04b69cd2.jpg	4
b2d5ff9d-0c2b-4df4-a674-065101774e31	6be21a58-6046-4450-bd10-98838530f15a	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/sneakers/rieker-rieker-08661-12/4da9c126-7761-4bde-8aac-f5ddceb093b9.jpg	3
ec37018a-3a00-410d-aabb-4b7f673b7516	6be21a58-6046-4450-bd10-98838530f15a	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/sneakers/rieker-rieker-08661-12/d1e66590-765c-46c6-bfc8-6a38d3b32a84.jpg	1
14028f61-3fdc-424b-8b74-d732cfc6ba2b	a5555555-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/dr-martens-dr-martens-1460/8c9b87e8-fc36-4a77-bf0d-c3112606a611.jpg	0
1aa00891-8d94-4172-a939-d7ca4a9a4072	a5555555-0000-0000-0000-000000000002	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/dr-martens-dr-martens-1460/c0f6d2b3-ca45-4f24-b74e-970a257df966.jpg	1
1d46a8bf-ef46-43ea-aecb-39a05eeee8d5	7b53f158-5f52-4ae7-b719-737a5b6b2c2d	https://shoephotos.blob.core.windows.net/product-images/2026/10/other/other/unknown-test-boots-2/6aaf1dff-1e8f-4d74-9db7-233546018187.jpg	0
1f301d95-03d1-4166-a1ca-7cd9d92f0b3a	7b53f158-5f52-4ae7-b719-737a5b6b2c2d	https://shoephotos.blob.core.windows.net/product-images/2026/10/other/other/unknown-test-boots-2/1c915906-14e1-442e-a2c1-f054b921afd5.jpg	2
2b22a38f-3e0f-4d99-bcd0-65a1b788a3e3	7b53f158-5f52-4ae7-b719-737a5b6b2c2d	https://shoephotos.blob.core.windows.net/product-images/2026/10/other/other/unknown-test-boots-2/4e103689-b369-4ca3-81eb-9739c3c08342.jpg	4
a34029de-1191-44b5-8bbb-635bebd1618f	7b53f158-5f52-4ae7-b719-737a5b6b2c2d	https://shoephotos.blob.core.windows.net/product-images/2026/10/other/other/unknown-test-boots-2/eb42566b-4419-4009-bccd-1e1e3a58c687.jpg	1
a93a29b1-704a-43f2-8269-1e1e9c5b781b	7b53f158-5f52-4ae7-b719-737a5b6b2c2d	https://shoephotos.blob.core.windows.net/product-images/2026/10/other/other/unknown-test-boots-2/b13f896c-e004-4613-ac61-e9fc38dc8b54.jpg	3
3aadd53f-a527-4e8e-8522-8566c94a3d27	a4444444-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/timberland-timberland-6-inch-premium/d353bbbe-0320-4f78-9d30-2040027e2734.jpg	4
90f82d75-c337-4f0a-803e-65555b4ed4b7	a4444444-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/timberland-timberland-6-inch-premium/afa771db-edf0-4305-b552-87138f818a92.jpg	2
9b81e906-831a-4b21-ae41-084677eeefe4	a4444444-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/timberland-timberland-6-inch-premium/6134eddb-9c28-4a61-a679-da03099ef8a4.jpg	0
9eab8a0c-8b82-49f6-a856-3bb0b6a4a5ca	a4444444-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/timberland-timberland-6-inch-premium/44c15ca0-a163-4488-9ed2-7929b7a11b3d.jpg	1
e4e165c6-af38-4b96-a845-5403650b2cd9	a4444444-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/timberland-timberland-6-inch-premium/394ce265-01d6-4f23-9633-438f1a833118.jpg	3
7f5cd4a8-a32a-43e3-aac9-33c0baaf1901	a5555555-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/dr-martens-dr-martens-1460/908cb2d6-b56a-461e-94d1-b7378d1deda4.jpg	4
91274e36-6f36-4ee3-8012-85433bb63098	a5555555-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/dr-martens-dr-martens-1460/cd7d7129-31b0-434b-85a1-44b08a8a86e4.jpg	3
cb124e94-383c-45d4-99b2-eaefefa78ede	a5555555-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/dr-martens-dr-martens-1460/3a2cac32-dc05-4d0d-acac-f7c295fbb770.jpg	2
da40679c-804a-443e-bd04-01934292f923	a5555555-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/dr-martens-dr-martens-1460/a7c2201c-f4a9-41c4-898c-b5f619ca2043.jpg	0
ed276d32-8d6c-4177-8377-f50bec85e66a	a5555555-0000-0000-0000-000000000001	https://shoephotos.blob.core.windows.net/product-images/2026/10/men/boots/dr-martens-dr-martens-1460/ae094a1f-087b-41a0-b3c5-af10ea80f5d6.jpg	1
\.


--
-- Data for Name: product_reviews; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product_reviews (id, product_id, customer_id, customer_name, rating, text, created_at, updated_at, status) FROM stdin;
70a5e233-b8ca-4e34-a669-c4f72cadccc7	22222222-2222-2222-2222-000000000001	0c3a3cab-22ad-467f-b431-480387510f2a	Artem Vaitekus	5	best shoes!	2026-11-11 19:06:27.313803+00	-infinity	1
c7dcd1f0-79e0-4c70-8050-be0b1dd235d0	22222222-2222-2222-2222-000000000001	f28070ce-eb29-4b38-910a-c9b731086237	admin_test admin_test	5	best shoes 2	2026-11-11 19:13:24.252114+00	-infinity	1
\.


--
-- Data for Name: product_sizes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product_sizes (id, variant_id, size, stock_quantity) FROM stdin;
1eab7e8a-c4b7-4065-b5fb-3f2ecf19fa60	ef5e272b-58e6-47d4-aa27-dbeffcf4d278	43	11
954e83b2-6031-4ae6-a89e-8283e42ad534	ef5e272b-58e6-47d4-aa27-dbeffcf4d278	44	22
ba424a31-a195-4fd7-b629-de2d9f37a74c	ef5e272b-58e6-47d4-aa27-dbeffcf4d278	45	26
c3f4d688-0469-4da9-87e5-e1bdab74a3da	ef5e272b-58e6-47d4-aa27-dbeffcf4d278	46	11
fed0dea7-5c3a-49ee-8f33-b5594ac1f954	a4444444-0000-0000-0000-000000000001	39	3
4429f5aa-8d78-4d20-8ebd-ba2f07fc4e7e	a4444444-0000-0000-0000-000000000001	40	5
0bec964d-f25b-4dff-8ee6-a37f4806df86	a4444444-0000-0000-0000-000000000001	41	4
dc6ea554-95b3-4c1c-a039-e3d82cf3d8e6	a4444444-0000-0000-0000-000000000001	42	0
7d39bd85-c6e5-4c3f-9c20-cffa3d5712e5	a4444444-0000-0000-0000-000000000001	43	2
7a95a699-cbd7-44ba-83cc-d492927d9fa3	a4444444-0000-0000-0000-000000000001	44	1
ef9203d4-2b02-4c93-96ff-91e901ba2559	a5555555-0000-0000-0000-000000000001	37	4
f6fa6846-c66c-4a66-8be3-44dab9a34d1f	a5555555-0000-0000-0000-000000000001	38	6
39c62877-31b2-42b3-99cf-b562f9f9c423	a5555555-0000-0000-0000-000000000001	39	5
afc262d7-da3e-4447-ae2c-f0bdf210a298	a5555555-0000-0000-0000-000000000001	40	3
b6158f4b-4fac-4774-8de0-dc252db68e5c	a5555555-0000-0000-0000-000000000001	41	0
12c947a2-3e8f-409d-8f08-4c28dd53fe53	a5555555-0000-0000-0000-000000000001	42	2
7b5ec47f-6a56-410a-9269-0aab5906cbf2	a5555555-0000-0000-0000-000000000002	37	2
b421ad39-2449-4eaf-8359-17f2360275b2	a5555555-0000-0000-0000-000000000002	38	0
881a96a7-deee-4433-ba40-95b9c67ea10e	a5555555-0000-0000-0000-000000000002	39	4
38bbc149-fa32-44c7-936f-17ea15eadabf	a5555555-0000-0000-0000-000000000002	40	3
21e699c6-5622-4aab-b222-9c790e98c24c	a5555555-0000-0000-0000-000000000002	41	5
a1d8c226-dda4-4a44-a11b-0088857ca52e	a5555555-0000-0000-0000-000000000002	42	1
f5927810-22cb-43a8-9b1f-33bf0d072db7	a6666666-0000-0000-0000-000000000001	36	5
55828c11-6c6e-4d5a-bdad-e3b429abaf8c	a6666666-0000-0000-0000-000000000001	37	4
0e7ee80d-ea18-4ff7-a70f-39c7d0a69283	a6666666-0000-0000-0000-000000000001	38	6
c11e91f0-5134-4b3c-a77a-1a8fb20ea7f0	a6666666-0000-0000-0000-000000000001	39	0
0955f4c5-b1f8-4a12-a44a-da37613722ea	a6666666-0000-0000-0000-000000000001	40	3
c7cc1ce9-9b73-4c7c-b722-a6ba31fc28ab	a6666666-0000-0000-0000-000000000001	41	2
64e5472d-81b2-40a3-bbc5-31e5d906e75b	a7777777-0000-0000-0000-000000000001	36	4
b6c4fab6-f587-4a13-94ea-ec090dea5496	a7777777-0000-0000-0000-000000000001	37	6
91c7d903-e1a0-4b08-984a-2cd1932e83a6	a7777777-0000-0000-0000-000000000001	38	5
d9b5b539-2dd2-4332-a310-350766d4be81	a7777777-0000-0000-0000-000000000001	39	3
990166a3-1d15-4296-b3b2-b12be3fc87fa	a7777777-0000-0000-0000-000000000001	40	0
57f6ca67-5855-4c2d-9eae-60d405b63318	a7777777-0000-0000-0000-000000000001	41	2
9c6a23ec-17b6-4c59-a709-59eb73a3af6e	a7777777-0000-0000-0000-000000000002	36	3
96a4fae9-7253-4f41-a951-765322361957	a7777777-0000-0000-0000-000000000002	37	5
e7335595-041d-45c2-8e40-fb96e822eb56	a7777777-0000-0000-0000-000000000002	38	4
29d0a31c-3cdc-413a-a1d3-173f357073a9	a7777777-0000-0000-0000-000000000002	39	0
59964d99-ab4b-4475-a1af-1964a89528b2	a7777777-0000-0000-0000-000000000002	40	6
badc931b-bdf7-4b44-9ac0-a43753a72e23	a7777777-0000-0000-0000-000000000002	41	1
faf3a472-6429-4bab-97df-eee1c84a507f	a8888888-0000-0000-0000-000000000001	35/36	8
49bb5e8b-4556-4616-98c5-533392711f0a	a8888888-0000-0000-0000-000000000001	37/38	6
1589ecc8-db0b-4dd6-b297-ceba9e048e39	a8888888-0000-0000-0000-000000000001	39/40	5
fbae4ef0-3c72-4e72-8848-7604cbda0bc0	a8888888-0000-0000-0000-000000000001	41/42	0
ccbd8cbe-1c26-44a0-85b2-f8540d9efa69	a8888888-0000-0000-0000-000000000001	43/44	3
582ceac2-ffa9-4e05-8773-4550ae6a7573	a9999999-0000-0000-0000-000000000001	36/37	7
4c90f99e-ce6b-49b8-9a1e-7e57e60be361	a9999999-0000-0000-0000-000000000001	38/39	5
8abd9e3b-fccf-4eff-b4e3-762d8f4bc79f	a9999999-0000-0000-0000-000000000001	40/41	4
2b6f776a-960a-4b90-964c-afb008bb9c20	a9999999-0000-0000-0000-000000000001	42/43	0
4dccc2b1-2fc1-40ef-89ca-c059b3133bd8	a9999999-0000-0000-0000-000000000001	44/45	2
7d7ba757-6f8f-4146-959e-f4661c44e6e2	a9999999-0000-0000-0000-000000000002	36/37	6
1fb34341-cb5e-4456-813b-d2ebc00c1382	a9999999-0000-0000-0000-000000000002	38/39	4
57f0ad38-5756-423b-9a46-d6304ac86c7c	a9999999-0000-0000-0000-000000000002	40/41	0
c662b4cd-c59a-475a-bf58-d74b7314d33b	a9999999-0000-0000-0000-000000000002	42/43	3
d213a490-e195-4bd6-991d-14ef897c83ce	a9999999-0000-0000-0000-000000000002	44/45	1
d324b29b-13ab-4839-8c90-d50c156f78bd	41400c9b-0822-4234-9c3d-9c07cdead473	38	0
3780b04f-986e-456f-be78-b7a4b5505c03	41400c9b-0822-4234-9c3d-9c07cdead473	40	0
2a8305a2-a2ed-4254-828a-9b96c2e5ba1a	41400c9b-0822-4234-9c3d-9c07cdead473	41	0
6ee96a88-0fc6-4d33-bca8-ccf8e221c2f4	41400c9b-0822-4234-9c3d-9c07cdead473	43	0
296182eb-5395-4d4f-bc26-4b64e5229b0f	41400c9b-0822-4234-9c3d-9c07cdead473	37	20
c936fa89-83cd-4418-ba90-1a46dfdcdcc5	41400c9b-0822-4234-9c3d-9c07cdead473	44	4
943db55f-b95b-44fa-91f1-58e77be2f949	41400c9b-0822-4234-9c3d-9c07cdead473	42	3
4490f1f1-8f19-4d67-a9a4-4f7befbf9cc1	41400c9b-0822-4234-9c3d-9c07cdead473	39	3
6cb15e5f-d210-47bf-ade7-2e425b70be82	41400c9b-0822-4234-9c3d-9c07cdead473	45	23
c99d11e7-23f6-4c5d-9c7d-cf9cdfdf9ac4	41400c9b-0822-4234-9c3d-9c07cdead473	36	0
d3fc3ae7-cfdb-44ce-adfe-e56ba4242b9e	7b53f158-5f52-4ae7-b719-737a5b6b2c2d	42	44
05134360-9166-469d-8669-08817e13cd10	7b53f158-5f52-4ae7-b719-737a5b6b2c2d	43	21
0389f85b-052d-4754-ad79-104785cd22ec	7b53f158-5f52-4ae7-b719-737a5b6b2c2d	44	21
0f94c263-579b-4329-9e43-5a3922043b61	7b53f158-5f52-4ae7-b719-737a5b6b2c2d	45	11
b97f49f2-40f9-4289-ac07-1d2299104c40	7b53f158-5f52-4ae7-b719-737a5b6b2c2d	46	0
fefbe0e5-935e-4421-9d20-f32358fc3570	6be21a58-6046-4450-bd10-98838530f15a	41	0
71d0ccb4-0c91-4c0f-858f-4ea61efa2cb4	6be21a58-6046-4450-bd10-98838530f15a	42	12
1a2919ed-9d86-4c37-a16a-dbb374b5f1b4	6be21a58-6046-4450-bd10-98838530f15a	43	11
ed03a683-dcb6-4f49-985b-12fcce9e8326	6be21a58-6046-4450-bd10-98838530f15a	44	2
35a9fbef-7345-4438-b5b3-1e5f6f6c49bb	6be21a58-6046-4450-bd10-98838530f15a	45	34
\.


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
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.products (id, name, description, price, brand, sku, discount_percent, is_new, upper_material, lining_material, insole_material, sole_material, width, season, heel_height, purpose, style, brand_country, manufacture_country, category_id, created_at, updated_at, section, model_name) FROM stdin;
22222222-2222-2222-2222-000000000003	UGG Classic Short	Sheepskin lined short boots	4200	UGG	UGG-CLS-S	15	f	Замша	Овеча шкіра	Натуральна шкіра	ЕВА	G	Зима	2 см	Повсякденні	Casual	США	Китай	7c49c704-45d4-464d-a9aa-6a2dd62797fb	2026-10-19 13:52:44.81801+00	2026-10-19 13:52:44.81801+00	women	\N
22222222-2222-2222-2222-000000000001	Timberland 6-Inch Premium	Waterproof nubuck leather boots	5500	Timberland	\N	\N	f	Нубук	Текстиль	Натуральна шкіра	Гума	G	Зима	4 см	Повсякденні	Casual	США	Китай	15b497cc-a662-468a-8d7f-880eaa609949	2026-10-19 13:52:44.81801+00	2026-10-22 19:10:04.67253+00	men	\N
22222222-2222-2222-2222-000000000002	Dr. Martens 1460	Iconic 8-eye leather boots	4800	Dr. Martens	\N	\N	f	Натуральна шкіра	Текстиль	Натуральна шкіра	Гума	G	Осінь-Весна	4 см	Повсякденні	Casual	Великобританія	Китай	15b497cc-a662-468a-8d7f-880eaa609949	2026-10-19 13:52:44.81801+00	2026-10-26 15:35:18.255288+00	men	\N
33333333-3333-3333-3333-000000000001	Birkenstock Arizona	Two-strap sandal with contoured footbed	2900	Birkenstock	BRK-AZ	\N	f	Замша	\N	Пробка	ЕВА	G	Літо	1 см	Повсякденні	Casual	Німеччина	Німеччина	2b51cb8f-84c8-4440-a21b-98c36fbe31b5	2026-10-19 13:52:44.81801+00	2026-10-19 13:52:44.81801+00	men	\N
33333333-3333-3333-3333-000000000002	Havaianas Brasil	Classic flip-flop with Brazilian flag detail	850	Havaianas	HV-BRL	\N	f	Гума	\N	Гума	Гума	G	Літо	1 см	Пляжні	Casual	Бразилія	Бразилія	2b51cb8f-84c8-4440-a21b-98c36fbe31b5	2026-10-19 13:52:44.81801+00	2026-10-19 13:52:44.81801+00	men	\N
33333333-3333-3333-3333-000000000003	Crocs Classic	Lightweight foam clog with ventilation ports	1400	Crocs	CR-CLS	20	f	ЕВА	\N	ЕВА	ЕВА	G	Літо	2 см	Повсякденні	Casual	США	Китай	2b51cb8f-84c8-4440-a21b-98c36fbe31b5	2026-10-19 13:52:44.81801+00	2026-10-19 13:52:44.81801+00	men	\N
bdf0c8ea-7a90-47de-ad66-5c1b38cb4363	TAMARIS 1-15211-47/003	Чоловічі черевики Skechers Terraform\nОсобливості:\n• Технологія Waterproof гарантує водонепроникність моделі та герметичність швів\n• М'яка устілка з охолодженням та ефектом пам'яті стопи Air Cooled Memory Foam™\n• Високоякісна гумова підошва Goodyear забезпечує довговічність і відмінне зчеплення з різними типами покриттів\n• Протиковзна підошва забезпечує надійне зчеплення з поверхнею за будь-якої погоди\n• Вільна посадка в ділянці передньої частини стопи	2200	TAMARIS	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7c49c704-45d4-464d-a9aa-6a2dd62797fb	2026-10-20 14:35:53.355308+00	2026-10-20 15:08:13.844536+00	women	\N
ed156b20-647c-4348-8b7d-fdab4903cdd6	RIEKER 08661-12	Колір\tСиній\nМатеріал верху\tТекстиль+екошкіра\nМатеріал підкладки\tТекстиль\nМатеріал устілки\tТекстиль\nПовнота\tH\nСезон\tЛіто\nВисота каблука\t3.8 см\nМатеріал підошви\tEBA\nПризначення\tПосякденні\nСтиль взуття\tповсякденний (Casual)\nКраїна реєстрації бренду\tНімеччина\nКраїна виробництва товару\tВ'єтнам\n	3550	Rieker	\N	25	t	Текстиль+екошкіра	Пробка	фівфів	\N	\N	Всесезонне	\N	Повсякденні	\N	\N	\N	d8c32811-573d-48da-8e5c-f289f31ab8f9	2026-10-21 13:53:21.515544+00	2026-10-21 13:53:21.515563+00	men	\N
c1e0a395-bc20-4c90-882d-c58fad3fe884	test boots 2		3222	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	15b497cc-a662-468a-8d7f-880eaa609949	2026-10-22 18:56:32.348922+00	2026-10-22 18:56:41.954703+00	men	\N
1516638b-c513-4538-9dd6-d4637e9181b5	test_delete_image	lorem ipsum dolor set	2300	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	15b497cc-a662-468a-8d7f-880eaa609949	2026-10-26 15:05:27.654752+00	2026-10-28 15:43:39.699575+00	men	\N
\.


--
-- Name: __EFMigrationsHistory pk___ef_migrations_history; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."__EFMigrationsHistory"
    ADD CONSTRAINT pk___ef_migrations_history PRIMARY KEY (migration_id);


--
-- Name: categories pk_categories; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT pk_categories PRIMARY KEY (id);


--
-- Name: product_images pk_product_images; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_images
    ADD CONSTRAINT pk_product_images PRIMARY KEY (id);


--
-- Name: product_reviews pk_product_reviews; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_reviews
    ADD CONSTRAINT pk_product_reviews PRIMARY KEY (id);


--
-- Name: product_sizes pk_product_sizes; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_sizes
    ADD CONSTRAINT pk_product_sizes PRIMARY KEY (id);


--
-- Name: product_variants pk_product_variants; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_variants
    ADD CONSTRAINT pk_product_variants PRIMARY KEY (id);


--
-- Name: products pk_products; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT pk_products PRIMARY KEY (id);


--
-- Name: ix_product_images_variant_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_product_images_variant_id ON public.product_images USING btree (variant_id);


--
-- Name: ix_product_reviews_product_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_product_reviews_product_id ON public.product_reviews USING btree (product_id);


--
-- Name: ix_product_sizes_variant_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_product_sizes_variant_id ON public.product_sizes USING btree (variant_id);


--
-- Name: ix_product_variants_product_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_product_variants_product_id ON public.product_variants USING btree (product_id);


--
-- Name: ix_products_category_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_products_category_id ON public.products USING btree (category_id);


--
-- Name: product_images fk_product_images_product_variants_variant_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_images
    ADD CONSTRAINT fk_product_images_product_variants_variant_id FOREIGN KEY (variant_id) REFERENCES public.product_variants(id) ON DELETE CASCADE;


--
-- Name: product_reviews fk_product_reviews_products_product_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_reviews
    ADD CONSTRAINT fk_product_reviews_products_product_id FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: product_sizes fk_product_sizes_product_variants_variant_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_sizes
    ADD CONSTRAINT fk_product_sizes_product_variants_variant_id FOREIGN KEY (variant_id) REFERENCES public.product_variants(id) ON DELETE CASCADE;


--
-- Name: product_variants fk_product_variants_products_product_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_variants
    ADD CONSTRAINT fk_product_variants_products_product_id FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: products fk_products_categories_category_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT fk_products_categories_category_id FOREIGN KEY (category_id) REFERENCES public.categories(id);


--
-- PostgreSQL database dump complete
--

\unrestrict Qy3yoLbk5p4q4foLyQW7GfjchM2dVUdy09VPbrKBY7i5niryARpjyiggjwobdNp

