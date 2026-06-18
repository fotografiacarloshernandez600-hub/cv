-- ═══════════════════════════════════════════════════════════
--  schema.sql  —  Ejecuta esto en Supabase → SQL Editor
--  supabase.com → tu proyecto → SQL Editor → New query → Run
-- ═══════════════════════════════════════════════════════════

-- 1. PERFIL (foto, rol, datos de contacto)
create table if not exists perfil (
  id      int primary key default 1,
  photo   text,
  role    text,
  phone   text,
  email   text,
  city    text,
  languages text
);

-- Fila inicial con datos de Emmanuel
insert into perfil (id, photo, role, phone, email, city, languages)
values (
  1,
  '',
  'Project Management Professional · Superintendente de Obra · Lean Construction',
  '933 116 0489',
  'iemc_ema@hotmail.com',
  'Tlalnepantla, Edo. de México',
  'Español natal · Inglés intermedio'
)
on conflict (id) do nothing;


-- 2. REDES SOCIALES
create table if not exists social (
  id       uuid primary key default gen_random_uuid(),
  label    text not null,
  url      text not null,
  icon     text default 'web',
  ord      int  default 0
);

insert into social (label, url, icon, ord) values
  ('LinkedIn',           'https://linkedin.com/in/',    'linkedin', 1),
  ('WhatsApp',           'https://wa.me/9331160489',    'whatsapp', 2),
  ('Correo electrónico', 'mailto:iemc_ema@hotmail.com', 'email',    3),
  ('Perfil PMI',         'https://www.pmi.org',         'pmi',      4);


-- 3. EXPERIENCIA PROFESIONAL
create table if not exists experiencia (
  id       uuid primary key default gen_random_uuid(),
  dates    text,
  company  text not null,
  role     text,
  tasks    text[],          -- array de strings
  ord      int  default 0
);

insert into experiencia (dates, company, role, tasks, ord) values
('Oct 2025 – Actual',   'Axalta Coating Systems',        'Lean Construction — Superintendente de Obra',
  array['Planeación, coordinación y supervisión de la ejecución en planta: obra mecánica, pintura, instrumentación.','Cumplimiento de alcance, calidad, seguridad y costos bajo estándares ASME.','Aplicación de mejoras Lean para fabricación de pinturas automotriz.'], 1),
('Ago 2025 – Actual',   'Project Management Institute',  'Líder de Alianzas Empresariales',
  array['Liderazgo de estrategia de vinculación con empresas para impulsar membresías PMP/CAPM.','Definición de estrategias anuales y conciliación con directivos.','Representación en foros y eventos sectoriales.'], 2),
('Abr – Oct 2025',      'Empowerment del Carmen',        'Project Manager Consultant / Capacitador DC-5',
  array['Gestión integral de proyectos de construcción mecánica y anticorrosiva.','Capacitación en soldadura, MS Project, Oil & Gas, estimación de costos.','Seguimiento físico-financiero y gestión de riesgos.'], 3),
('Dic 2024 – Abr 2025', 'Welmon',                        'Project Manager',
  array['Dirección del ensamble de reactor de reducción directa; maniobras de 300–700 toneladas.','Ingeniería de soportes y horno para tratamiento térmico.','Pruebas No Destructivas e Hidrostáticas.'], 4),
('Oct 2021 – Sep 2024', 'DMGP Servicios de Integridad',  'Ingeniero de Construcción / Superintendente de Obra',
  array['Supervisión de obra mecánica, anticorrosiva y rehabilitación de tanques.','Normatividad API-510, API-570, API-650, API-653, ASME.','Control y administración de obra en campo.'], 5),
('Ene 2016 – Oct 2021', 'DMGP Servicios de Integridad',  'Supervisor de Obra / Ingeniero de Proyectos',
  array['Supervisión de líneas de hidrocarburos y trabajos hot tapping.','Propuestas técnicas, precios unitarios y control de calidad.','Gestión de riesgos OHSAS 18001.'], 6),
('Oct 2014 – Dic 2015', 'Grupo Diavaz',                  'Ingeniero Trainee',
  array['Proyectos Six Sigma y ensayos no destructivos.','Supervisión de soldaduras WPS 003-018 bajo NRF-PEMEX.','Análisis de Valor Ganado.'], 7);


-- 4. HABILIDADES
create table if not exists habilidades (
  id    uuid primary key default gen_random_uuid(),
  name  text not null,
  level text,
  pct   int  default 80,
  ord   int  default 0
);

insert into habilidades (name, level, pct, ord) values
  ('Gestión de Proyectos', 'PMP Certified', 97, 1),
  ('Lean Construction',    'Avanzado',      92, 2),
  ('Scrum / Agile',        'Scrum Master',  88, 3),
  ('MS Project',           'Avanzado',      88, 4),
  ('Normas API / ASME',    'Experto',       95, 5),
  ('AutoCAD',              'Intermedio',    72, 6),
  ('SAP ECC',              'Básico',        48, 7),
  ('Office 365',           'Avanzado',      85, 8);


-- 5. EDUCACIÓN
create table if not exists educacion (
  id      uuid primary key default gen_random_uuid(),
  year    text,
  degree  text not null,
  school  text,
  country text,
  ord     int  default 0
);

insert into educacion (year, degree, school, country, ord) values
  ('2025–2028', 'Scrum Master Professional Certificate',               'Certiprof',                             'México',         1),
  ('2024–2027', 'Project Management Professional (PMP®)',              'Project Management Institute',          'México',         2),
  ('2024–2027', 'Certificación PMI-CP®',                              'Project Management Institute',          'México',         3),
  ('2016–2019', 'Maestría en Diseño, Gestión y Dirección de Proyectos','UNINI / Universidad Europea del Atlántico','México · España',4),
  ('2009–2013', 'Ingeniería Electromecánica — Esp. Automatización',   'Instituto Tecnológico de Tapachula',    'México',         5);


-- ───────────────────────────────────────────────────────────
--  PERMISOS (Row Level Security)
--  Lectura pública, escritura solo con anon key desde admin
-- ───────────────────────────────────────────────────────────
alter table perfil      enable row level security;
alter table social      enable row level security;
alter table experiencia enable row level security;
alter table habilidades enable row level security;
alter table educacion   enable row level security;

-- Permite leer a cualquiera (CV público)
create policy "lectura publica" on perfil      for select using (true);
create policy "lectura publica" on social      for select using (true);
create policy "lectura publica" on experiencia for select using (true);
create policy "lectura publica" on habilidades for select using (true);
create policy "lectura publica" on educacion   for select using (true);

-- Permite escribir solo con la anon key (panel admin)
create policy "escritura anon" on perfil      for all using (true) with check (true);
create policy "escritura anon" on social      for all using (true) with check (true);
create policy "escritura anon" on experiencia for all using (true) with check (true);
create policy "escritura anon" on habilidades for all using (true) with check (true);
create policy "escritura anon" on educacion   for all using (true) with check (true);
