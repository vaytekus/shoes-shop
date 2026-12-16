--
-- PostgreSQL database dump
--

\restrict SWDyeux9c49O6f5Nyqzs387DihUE4PpVbll4NMH5aNemuJeeCiMSRQUdqShZKeK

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
-- PostgreSQL database dump complete
--

\unrestrict SWDyeux9c49O6f5Nyqzs387DihUE4PpVbll4NMH5aNemuJeeCiMSRQUdqShZKeK

