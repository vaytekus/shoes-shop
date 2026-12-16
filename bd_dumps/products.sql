--
-- PostgreSQL database dump
--

\restrict YogHQaDnReSQqnOnpdTRl04oEoG2IJRHvmMVMWdDhKqE4MGkj5TXZcWPbrTPFgG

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
-- PostgreSQL database dump complete
--

\unrestrict YogHQaDnReSQqnOnpdTRl04oEoG2IJRHvmMVMWdDhKqE4MGkj5TXZcWPbrTPFgG

