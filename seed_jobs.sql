--
-- PostgreSQL database dump
--

\restrict Gu3tKEvpWNAqjRQtoDaDBbW0qOvW63psfsbMlrkJy5OamFJUP6cIEzZ8oLQXBaE

-- Dumped from database version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)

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

--
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: jobuser
--

INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (3, 'Senior Android Application Developer', 'Johnson Health Tech North America Inc', 'Vancouver', 'https://www.indeed.com/pagead/clk?mo=r&ad=-6NYlbfkN0CLPKEbY5Ci6wqHP6r_PCOA2yKyJQl9_VOJadosZNE0jrCLF7ljn6ChE5fygd_l9XzeL_MEN93PoxIVN7qspoAMHbnAbRMY9G1Payk9Y2KFUayF_-q0fu354LyXRqc7L21pJrk0JWUFG_bFeQBLhSWjKz_bUnA6STocxARhTobuzN5sGPGEkvMSZv6w9DxlS-PhpjI-wvz6CbP6ws14aPtrIgYARrnsKtz8-YIYo1tMia59TDLatjvgwynzJGQZDHMEuoZDSmfvSfzU8wRixyznu-qCZ3m4DNe4RH_3R3Nz6y1boS85Ajz1LuCfwiZ3QqTFVpEd90PqzPB1sGlHrUINjFvfiW2-TsZnwb-bkM1bR_I0fLlAGYW42y1bNqebzCFhbCd1F4b-czuxrNQrWgf0KDx-UHGGvb3Wje7aWxN9eEEVEDp7GGhlRM2MU5-XA_pdrVPGB5HobDie8MI_3hqR7-wO6uEqPGb-P7_t26CKdSzipF518P__BBLfXBLzbuDedCLENgrCqYYZ76-sizYSsHkQd6njyqVGwGLOu2u0fogZXjiojG1vsqCJ_SE5qkP7KH1s6eeRTfkdUcJFalArQJogEDQB96k0a4KNNQIKOkHHF9-G-8IANR-22ZxIEmTzNfU6VGnS0VOUcbegXLhAKmjOZIkSr7iR1eBpP0KEDioJxtNbpvwCtzX9MsNt9Mi30RXf6EwcqMf0mbYwyk2Y6ONx1XhO2u5p-tuOmq9wkBFrzQOnrNvX5nV5oF6rAzHGJuKE9BSeyHQCqW6Z5U-YCILV8DHxnCjSN0E9BOupDQ==&xkcb=SoB16_M3kJxJOPykLR0MbzkdCdPP&camk=UoKtGZLa3XIGugEEt_MxMw==&p=2&fvj=0&vjs=3', NULL, '2026-04-16 00:55:17.916311');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (4, 'AI Full Stack Engineer, Manager - Tax Transformation', 'Deloitte', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=e86cc64c1eadb6de&bb=6n6Lf-6c85cr7Ood3eO5knuRVVeZS946n-JUPNZ7NmrjDqhnWcCHod9kZfaI96W5W43B_LTU6haKnmK7nwpa2QGiDxLrFm8Ti5c9xL-Wjj1i7vGSY8G5SKUEfg7-w_MM&xkcb=SoBo67M3kJxJOPykLR0DbzkdCdPP&fccid=9e215d88a6b33622&vjs=3', NULL, '2026-04-16 00:55:17.916311');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (5, 'Lead ServiceNow Software Engineer', 'Deloitte', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=d23eab50c9d5a97f&bb=6n6Lf-6c85cr7Ood3eO5kmqn0nSeCQ5atSdm_Vo3EVAqZWKZ9Bwkla6uKaMpMNuVKsMBMr9YQrBCAl4FZmQfI_Z53fgNmwGERMqqB_8AeKLm3-vPoRHcQGHT8Wh4Yv0_&xkcb=SoDc67M3kJxJOPykLR0CbzkdCdPP&fccid=9e215d88a6b33622&vjs=3', NULL, '2026-04-16 00:55:17.916312');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (6, 'Senior Database Site Reliability Engineer', 'TherapyNotes.com', 'Vancouver', 'https://www.indeed.com/pagead/clk?mo=r&ad=-6NYlbfkN0AfEq5j7saNRG5aU_mvVTuWOB9eeCeHIli2OtKfZJ_lUxm0eLsg_46YPMmqx8MlArNJULreshSxCUHeEvcZIl7mieqlBwy4CmMtcFhf-6TdKIVIoJcuQF-tBlKvVM9Il1z3q7mAnPg2_xYf4ucXPjEqRZL1_LEqc63fHFX7djjO0NLohmtMMbt5iZFVHBVCtzVWUCXez1QChXE6ZbFMYpZU-5uT8L0Xqpyf9ihuVywLTcMwjnSwqhRgFtSGcUMaRo3zkpeDYmh3JYzH7AHKgUghW8tOWiboxnSI7KBxDHO-jflIv2nCwe5c7DuCEp5bEDQeSMf2N6uRkrAivC38HTlLTK0OxaiLZWlZhCXLimFRgh4WHv0qs9Cte28hBNIvRWoZ0k8Az5veyUqOyR8B9akHSHI_I2D0vhtX-03bRQgNddjmfP36kgELC1n6yDkr8Veq9nva6FE3Nz17dCe8dttjV6l7OoSwacdw5SYFnbfT6rZTMfIK7nB9_5V0vQFaddED--AUvKPcinYMEpoPX9ezN2Slil9Z6F0xosjdiwTAj6_CkjeyFKt7U1BXQYQHYQDw_NfDN3l9CrHBQ1QvbMzBldK8M9il3uz80-2yaUGTdfO8NrkUIxVZZ8ad0PavhvePlp4sI0wFHuwe2ileJj7z0ihwlWPBp24=&xkcb=SoC16_M3kJxJOPykLR0BbzkdCdPP&camk=UoKtGZLa3XIRDPQz2_zbzg==&p=5&fvj=0&vjs=3', NULL, '2026-04-16 00:55:17.916312');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (7, 'Engineering Manager - PxE Platforms', 'Deloitte', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=066fed52b6919fae&bb=6n6Lf-6c85cr7Ood3eO5kosueq5_ArcWdqywF1fhiV27TMXKTsxQg313Jkzrbh8dGlr5LX8viP1MlBU4fZQJV9se4ZTnQI1-3wrl8a_vaaDvBBvELsZCi_gPk1vFPgbg&xkcb=SoD167M3kJxJOPykLR0AbzkdCdPP&fccid=9e215d88a6b33622&vjs=3', NULL, '2026-04-16 00:55:17.916313');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (8, 'AI Engineer, Manager - Tax Transformation', 'Deloitte', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=7970acbdc373c74b&bb=6n6Lf-6c85cr7Ood3eO5kjhcwtwdAOI7LNMpNA_YZbZR6sA5JpwsxR61LzFE50csc6YI450teakzeOYsbgOzcFfjRWXpPITcPJZWBqm7NsCdrXRt9FSqZ9JiS4fwfzZ5&xkcb=SoB767M3kJxJOPykLR0HbzkdCdPP&fccid=9e215d88a6b33622&vjs=3', NULL, '2026-04-16 00:55:17.916313');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (9, 'Senior Consultant - GenAI Full Stack Developer', 'Deloitte', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=c6563c9072cece55&bb=6n6Lf-6c85cr7Ood3eO5kph4qeYGKKwHOjdF61aLaID-6bVWWB9GROHmAwEY0lrlmy93yDveGh5X9Exqwbk7fjiFqGXdfnNYKBC_-YwVzwZEQlYwPHSOA-you0SFE9GO&xkcb=SoDm67M3kJxJOPykLR0EbzkdCdPP&fccid=9e215d88a6b33622&vjs=3', NULL, '2026-04-16 00:55:17.916314');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (10, 'Engineering Manager - Product Engineering A&A', 'Deloitte', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=d323c04d8648f7f4&bb=6n6Lf-6c85cr7Ood3eO5kqwB9Rx--XLHScgBruIwGqXli9R_73HE8DRcoJHlwWVcj_KXE5hooxAPjIQoTWW97Uqb5_XtEBGI18GaoNPdmdxqrFlFwRV9_XLsH9Y7-VCb&xkcb=SoDB67M3kJxJOPykLR0bbzkdCdPP&fccid=9e215d88a6b33622&vjs=3', NULL, '2026-04-16 00:55:17.916314');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (11, 'Engineering Manager - Product Engineering A&A', 'Deloitte', 'Vancouver', 'https://www.indeed.com/viewjob?jk=f1e2d3c4b5a67890', NULL, '2026-04-16 00:55:17.916314');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (12, 'Lead Fullstack Engineer', 'Deloitte', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=7d4b1e3afd8bb015&bb=6n6Lf-6c85cr7Ood3eO5krB1mRJX9DKPUmS1HXh0ngwF6WjBGHN5Ub8mVtssPgVUQvQuk6Fov4By9cL1Bgzuf8383AEXRmaw3ql4oca2bwukQkWKmmlMW0XKLVzh3nPr&xkcb=SoDS67M3kJxJOPykLR0fbzkdCdPP&fccid=9e215d88a6b33622&vjs=3', NULL, '2026-04-16 00:55:17.916315');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (13, 'Lead Full Stack Engineer', 'Deloitte', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=d8258a3c616d1161&bb=6n6Lf-6c85cr7Ood3eO5koldDspPM6VX56XxpX0ZaB_BKaBdaVhhs54-m43229m93AOpNAAcXeb_TBsAXwRy71e1U5G2Bj1bSqhZHl-LhLGwawHgCvrLAmj9TdT-7KGF&xkcb=SoBm67M3kJxJOPykLR0ebzkdCdPP&fccid=9e215d88a6b33622&vjs=3', NULL, '2026-04-16 00:55:17.916315');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (14, 'Manager - GenAI Full Stack Developer', 'Deloitte', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=75a85c55203897ef&bb=6n6Lf-6c85cr7Ood3eO5kkPraS9Rj7t_h_alLIJvfRGQWPz0dp4IVJDZ1t8o6mMLg_yM5zv5I09yIjDF8AZZ229XecpSdSMdtIRWDe89E4dp785R8ZxBOJ-B3dIQiMp8&xkcb=SoD767M3kJxJOPykLR0dbzkdCdPP&fccid=9e215d88a6b33622&vjs=3', NULL, '2026-04-16 00:55:17.916316');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (15, 'Forward Deployed Software Engineer-Palantir Foundry-Director', 'PRICE WATERHOUSE COOPERS', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=7f2cfde9764fadbe&bb=6n6Lf-6c85cr7Ood3eO5klpTWG7hXkmwhQydUx4W250RLPtYG-HuF0ma9cWqYFFtxxpZ6BpmJINg82i6rhPHOWqB6Ga0F7WCVYyG3jx_sad_pvCBL8H4sM-wp5B_TI16&xkcb=SoBP67M3kJxJOPykLR0cbzkdCdPP&fccid=5e964c4afc56b180&vjs=3', NULL, '2026-04-16 00:55:17.916316');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (2, 'Software Engineer I (UI/UX Engineer)', 'Open Dental Software', 'Vancouver', 'https://www.indeed.com/pagead/clk?mo=r&ad=-6NYlbfkN0AKPWZsiSsGVsCbCuz671PqLeCoc4zvkJCuGTk5psuLhb9FpfeuZ9vIhnO_JGOdj05eBKbxGA0KZcKxkcpnj9Wifh-mDwnLRGzcq6uHYHqBCLBrJoODPYFQjoRvilrAtyiDiuufm-h4tENa2CehP4rplweFAGhY9PiknCS9PbPUf0n9IiRPLPwRNbgNWCe7wgZMj5r0l50AJdow3286QdukPYrS1KRt784inV7TovdvOmjgEBWZpdXAySvlS-S1l6SmlL5rfsoprvUuicmGeGSescFDUl0dLvVEBcI9rMtaJvJy7QWubv78DvmyF06fHtyOJ_nODip_9MCduwX3dOnjBsf12JW9AFmxnFjlEBKHR0gWsTnPqogR6YwTbuaye_26ytuGLB-Yg6bZ35uGo84o162KBsmX4c0L2UW7rAXPOjXfPE8XJiOQXuXwlXuVcBuqU0Fo3g8uzMqTjuYV6ia1zu16xNrgDuuicA2aYENPjbMnzy-2isnagEkOZW0OkTI1E_T5YtuPhJTMU4eE-ZyI7xZNxrlv7-2ksLleEwGFrAGraNOY2j0RcvhJ1u1S2i4DtS_65imu33oTG8wsMSE8ew_JvAYIsfmqWdhWkmBjjOSSSdZ_cXkdcNYc_mMDuPwgvdF4TSkvXng8SoNgTSoSSNLl2CrPFwBGrQoue8QcVoUsLew8aQl6ZeWQqhHsvXQAE3YOGaoqHaWlylycCc5W&xkcb=SoDB6_M3kJxJOPykLR0NbzkdCdPP&camk=UoKtGZLa3XIQqEz-tLSrKw==&p=1&fvj=0&vjs=3', 'This position will primarily involve designing new applications and features via mockup tools and implementing these designs in Flutter. There is a strong emphasis on understanding what constitutes a good user experience both from a visual and an interactive perspective. Interested candidates must submit a portfolio that contains websites/web applications demonstrating their abilities.


The ideal candidate for the UI/UX Engineer position will meet the following requirements:




Bachelor''s degree in Graphic Design, Computer Science, or a web design related field


Solid understanding of HTML/CSS


Professional appearance and demeanor




Helpful, but not required:




Experience with Flutter


Experience with SaaS/SCSS


1-3 years of experience in designing web sites/applications




Job Responsibilities:




Create web application mockups based on written concepts and requirement lists


Ensure that all web designs are compatible with desktop and mobile devices


Implement layout and styling in Flutter following patterns, style guides, and best practices


Maintain documentation for style guidelines and relevant internal processes


Collaborate with software engineers and support technicians


Maintain confidentiality


Independently manage time




Benefits include very good medical and dental insurance, 401k with match, paid holidays and paid time off (vacation or sick time). Wage for this position starts at $35-37/hr DOE, 40 hours/week. While we do not require employees to work over 40 hours/week, we generally allow it for employees who are interested.


Drug test and background check will be required. We generally don''t hire someone who lives far outside of Salem because it''s beneficial for us to have employees who live near the office. Open Dental considers all applicants who are authorized to work in the United States, except those who require visa sponsorship or any other visa related action from the employer, this includes F1, H1B, and J1 visa holders. Applicants must include current physical address to be considered for this position.


To be considered for this position, a portfolio must be submitted with your resume.


Job Type: Full-time


Pay: $35.00 - $37.00 per hour


Benefits:




401(k)


401(k) matching


Dental insurance


Employee assistance program


Health insurance


Life insurance


Paid time off


Vision insurance




Work Location: In person', '2026-04-16 00:55:17.91631');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (16, 'Forward Deployed Software Engineer- Palantir Foundry- Senior Manager', 'PRICE WATERHOUSE COOPERS', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=f48543a924a86476&bb=6n6Lf-6c85cr7Ood3eO5kueTWOd5hJfJfeMq6AfDX1KsTEiCbLEt2SsbW9wemRSxW0uLHO0XUKhLvvrtOJH66GGkn9lOHPpOdb6XSSNQtnW3H-bDLkn4vcvKhV25Cxbn&xkcb=SoCm67M3kJxJOPykLR0TbzkdCdPP&fccid=5e964c4afc56b180&vjs=3', NULL, '2026-04-16 00:55:17.916317');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (17, 'AI-Native Engineering Lead, Full Stack - Manager', 'PRICE WATERHOUSE COOPERS', 'Vancouver', 'https://www.indeed.com/rc/clk?jk=7e13524f7c316f12&bb=6n6Lf-6c85cr7Ood3eO5kph4qeYGKKwH0L1A6K9s0dTaphhsMFNAYRG0F6hn9MTGrkbSWy0oj0HoFIB-6TZf4JW-t0IwM8ejNEV51Ob46wer2c9ScaZKDt_X8Z-bVpXi&xkcb=SoAS67M3kJxJOPykLR0SbzkdCdPP&fccid=5e964c4afc56b180&vjs=3', NULL, '2026-04-16 00:55:17.916317');
INSERT INTO public.jobs (id, title, company, location, link, description, date_scraped) VALUES (1, 'Contract Software Engineer - AI Trainer', 'DataAnnotation', 'Vancouver', 'https://www.indeed.com/pagead/clk?mo=r&ad=-6NYlbfkN0CnM4TERr6XuVBW3VTRACvDXDx9S3Pbn6a0SwhkmoLTiIZpxuUfjFtTfCfdb-RN_CHLw_8aZEHGNX2dpVK0lyjbR3r8E0JQx60zud33Yda7PvnG1dEA1Sv1zD9XyKDQC2Y-2hKtiXNcj6e5PCTCkK9obljhioHtxUOEoco0mwW-gUgEBWBuz0gkyW2H8LHxCzqGspKI8VIZhFrZv0M5WSh2UKbZe2bKRxXi2R38jxo5yI0bHlywsgYLvWOleRY8iiYlAPLn3nmP_yOArKRMGJPH-6ZZ7ol2FQ23pyIzlOr7HuPuPzz0EZ8Y-UUHxAtwGf4IotlsQFGh_iiJ9v49N-bUyFf9GmR0jrEgj-xqMgT8qMdAn2vuNK71s7HbVAtFaWkRu4Pbv6RC73S_zljW9aw-ArHgl9N6VKVfTQOy-Rr0gVMF0TY_iar510vE8f4vr_NjsBS_VbBQlQquqAa58kRLLXplmf1ZW9A-5exHY4OLq0G8W2NEM-DuXXkAcUR4QrcgZcKNURx4VKhaqaoB5s-83spT9BPl7YgYbCx7ujxs4v23Hn2q2J0Uxwg_sPokUJqS2YWpXCQRgCkO4qi76EfIE0PPkJQ6I18Zhd24OI1nSDltXHxRIwlLzHj4ha6fBeJa6CH-dImvPxMaRbCNFqipVRC582NLYBZhRoHScakXDIVebBPAFD4plPjTVxJVhJD_zDYzqZIVid7dtJ-Akb8ahCG3qno5oX8AniHVjow2GmKxu5KoTvsDJe9VFe_5Ljb14klufSyhWls-eO1FLE-b3Pf-WB4EDWLi_9x0yFo9uIrgnbpclWvzX3WIVcZMnpkVqExMQSHNiScHORCV0g4JRZkCIfFLdbNhj6psoXvzwcfcquGeftHGBGuUCZAMwlf2XRGzU_4Ox-PJJICgK8YtNCllf6rHkKs=&xkcb=SoBc6_M3kJxJOPykLR0ObzkdCdPP&camk=UoKtGZLa3XJ4m_FGbRlp_w==&p=0&fvj=0&vjs=3', 'Join the DataAnnotation team and contribute to developing cutting-edge AI systems, while enjoying the flexibility of remote work and setting your own schedule.
We are looking for a proficient Contract Software Engineer - AI Trainer to help advance AI development. As a member of DataAnnotation’s coding team, you’ll be part of a growing community of over 100,000 professionals — including front-end, back-end, full-stack, machine learning, and other engineers — who are driving real-world impact in AI development.
Our platform offers an engaging blend of flexibility and challenge: you’ll work closely with state-of the art AI models to take on programming tasks that include creating and solving challenging coding problems, building beautiful apps with rich functionality, and synthesizing insights through data analysis and visualization. Your work directly contributes to refining intelligent systems that learn, adapt, and evolve. Some team members fit this work alongside a full-time role, while others treat it as their primary focus, choosing projects and schedules that align with their availability and goals.
To get started, once you sign up for an account, you''ll take a short assessment (this serves as our version of an interview). If you pass that assessment, you’ll receive an email confirmation, and paid work will become available to you through our platform.
Benefits:
Fully remote: work from anywhere in the US, Canada, UK, Ireland, Australia, and New Zealand.
 Flexible schedule: choose which projects you take on and when you work.
 Competitive pay: projects are paid hourly, starting at $40+ USD per hour. Opportunities for higher-paying projects are available with strong performance.
 Impact: help shape the future of AI technologies.
 Responsibilities:
Design and solve diverse coding problems used to train AI systems.
 Write clear, high-quality code snippets and detailed explanations.
 Evaluate AI-generated code for accuracy, performance, and clarity.
 Provide feedback that directly shapes the next generation of AI models.
 Qualifications:
Fluency in English (native or bilingual level).
 Proficiency in at least one of the following programming languages or frameworks: JavaScript, TypeScript, Python, C, C#, C++, React, Go, Java, Kotlin, or Swift.
 Excellent writing and grammar skills.
 A bachelor’s degree (completed or in progress).
 Previous experience as a Software Developer, Coder, Software Engineer, or Programmer is preferred.
 Note: Payment is made via PayPal. We will never ask for any money from you. PayPal will handle any currency conversions from USD. This job is only available to those in the US, Canada, UK, Ireland, Australia, and New Zealand. Those located outside of these countries will not see work or assessments available on our site at this time.
#INDCODSTN
Pay: $40.00 - $60.00 per hour
Benefits:

Flexible schedule

Work Location: Remote', '2026-04-16 00:55:17.916306');


--
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: jobuser
--

SELECT pg_catalog.setval('public.jobs_id_seq', 17, true);


--
-- PostgreSQL database dump complete
--

\unrestrict Gu3tKEvpWNAqjRQtoDaDBbW0qOvW63psfsbMlrkJy5OamFJUP6cIEzZ8oLQXBaE

