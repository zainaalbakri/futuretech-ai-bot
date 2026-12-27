-- FutureTech Academy: 3 tables = 3 Excel sheets
-- Supabase > SQL Editor > New query > paste > Run

-- 1) Tables
create table public.courses (
  id text primary key,
  course_name text not null,
  category text not null,
  duration_weeks int not null,
  total_hours int not null,
  base_price_egp numeric not null,
  discount_percent numeric not null default 0,
  -- same formula as the Excel sheet: base * (1 - discount/100)
  final_price_egp numeric generated always as (round(base_price_egp * (100 - discount_percent) / 100, 2)) stored,
  attendance_mode text not null,
  level text not null,
  enrollment_status text not null,
  description text not null
);

create table public.branches (
  id text primary key,
  branch_name text not null,
  city text not null,
  full_address text not null,
  nearest_landmark text not null,
  phone_whatsapp text not null,  -- text keeps the leading zero
  working_hours text not null,
  rooms_labs int not null,
  facilities text not null
);

create table public.policies_faqs (
  id text primary key,
  category text not null,
  question text not null,
  answer text not null
);

-- 2) Security: only the secret key (used by n8n) can read the tables
alter table public.courses enable row level security;
alter table public.branches enable row level security;
alter table public.policies_faqs enable row level security;
grant select on public.courses, public.branches, public.policies_faqs to service_role;

-- 3) Data
insert into public.courses
  (id, course_name, category, duration_weeks, total_hours, base_price_egp, discount_percent, attendance_mode, level, enrollment_status, description)
values
  ('C-01', 'AI Automation Diploma', 'AI & Automation', 12, 72, 6500, 15, 'Hybrid (Offline + Online)', 'Beginner to Advanced', 'Open', 'Learn n8n, UiPath, Supabase, and AI Agents to build end-to-end automated workflows'),
  ('C-02', 'Comprehensive Data Analysis Course', 'Data', 10, 60, 5200, 10, 'Hybrid (Offline + Online)', 'Beginner to Intermediate', 'Open', 'Excel, SQL, Power BI, and Python (Pandas & NumPy) with hands-on projects'),
  ('C-03', 'Machine Learning Diploma', 'Artificial Intelligence', 14, 84, 7800, 20, 'Offline', 'Intermediate to Advanced', 'Open', 'Scikit-learn algorithms, data preprocessing, model evaluation, and deployment'),
  ('C-04', 'Intensive n8n & AI Agents Workshop', 'AI & Automation', 3, 18, 2200, 0, 'Online', 'Beginner', 'Open', 'Build smart chatbots integrated with WhatsApp, Telegram, and spreadsheets'),
  ('C-05', 'Database Course (SQL Server & PostgreSQL)', 'Programming & Databases', 6, 36, 3000, 10, 'Offline', 'Beginner', 'Open', 'Relational database design, advanced queries, and complex SQL joins'),
  ('C-06', 'Python Programming & Problem Solving', 'Programming', 8, 48, 3500, 15, 'Hybrid (Offline + Online)', 'Beginner', 'Open', 'Python fundamentals, data structures, and practical project implementation'),
  ('C-07', 'C++ & Problem Solving Course', 'Programming & Algorithms', 8, 48, 3200, 10, 'Offline', 'Beginner to Intermediate', 'Open', 'Preparation for competitive programming (ICPC) and core algorithms'),
  ('C-08', 'Frontend Web Development (React)', 'Web Development', 12, 72, 6000, 15, 'Hybrid (Offline + Online)', 'Beginner to Advanced', 'Coming Soon', 'HTML, CSS, JavaScript, and React with 4 fully responsive web projects'),
  ('C-09', 'Power BI & Tableau Data Visualization', 'Data', 5, 30, 2800, 0, 'Online', 'Intermediate', 'Open', 'Design interactive dashboards and analyze key performance indicators (KPIs)'),
  ('C-10', 'Business Process Automation with UiPath (RPA)', 'Automation', 8, 48, 4800, 10, 'Offline', 'Intermediate', 'Open', 'Build software robots and use REFramework to automate repetitive tasks'),
  ('C-11', 'Complete AI & Data Track Bundle', 'All-in-One Bundle', 24, 144, 14500, 25, 'Hybrid (Offline + Online)', 'All Levels', 'Open', 'Includes Data Analysis + Machine Learning + n8n Automation with graduation project and career mentorship'),
  ('C-12', 'RAG & Vector Databases Workshop (Supabase)', 'Artificial Intelligence', 2, 12, 1800, 0, 'Online', 'Intermediate to Advanced', 'Full', 'Store embeddings in pgvector and connect them with LLMs to query documents');

insert into public.branches
  (id, branch_name, city, full_address, nearest_landmark, phone_whatsapp, working_hours, rooms_labs, facilities)
values
  ('B-01', 'Main Branch - Nasr City', 'Cairo', '15 Makram Ebeid St., 4th Floor, above Banque du Caire', 'Citystars / Child Park', '01012345678', 'Sat - Thu: 10:00 AM to 10:00 PM', 8, 'High-speed Wi-Fi, equipped computer labs, student lounge, cafeteria'),
  ('B-02', 'Dokki Branch', 'Giza', '42 Mosaddeq St., next to Dokki Metro Station, 3rd Floor', 'Dokki Metro Station', '01123456789', 'Sat - Thu: 9:30 AM to 9:30 PM', 6, 'Smart display screens, central AC, tech library, all-day customer service'),
  ('B-03', 'Maadi Branch', 'Cairo', '8 El-Nasr St., New Maadi, El-Safwa Tower, 2nd Floor', 'Maadi Grand Mall', '01234567890', 'Sun - Fri: 11:00 AM to 9:00 PM', 5, 'Dedicated workshop halls, coworking spaces, parking garage'),
  ('B-04', 'Alexandria Branch - Smouha', 'Alexandria', '21 Fawzy Moaz St., in front of Smouha Club, 5th Floor', 'Smouha Sporting Club', '01545678901', 'Sat - Thu: 10:00 AM to 9:00 PM', 6, 'Modern labs, equipped lecture halls, trainee rest area'),
  ('B-05', 'Mansoura Branch', 'Dakahlia', 'Suez Canal St., Doctors Tower, 3rd Floor', 'Mansoura University (El-Galaa Gate)', '01098765432', 'Sat - Thu: 10:00 AM to 8:30 PM', 4, 'Free Wi-Fi, practical training PCs, small cafeteria');

insert into public.policies_faqs
  (id, category, question, answer)
values
  ('P-01', 'Payment Methods', 'What payment methods are available to book courses?', 'Cash at any branch, InstaPay, Vodafone Cash, or bank transfer.'),
  ('P-02', 'Installments', 'Is there an installment plan for diplomas?', 'Yes, diplomas longer than 8 weeks can be paid in two installments: 50% upon registration and 50% after 4 weeks from the start date.'),
  ('P-03', 'Refund Policy', 'What is the refund policy upon withdrawal?', 'Full refund at least 7 days before the course starts, or 50% before the second lecture. No refunds are issued after the second lecture.'),
  ('P-04', 'Certificates', 'Do trainees receive a certificate upon completion?', 'Yes, every trainee receives a certified completion certificate from the center after attending 75% of lectures and successfully submitting the graduation project.'),
  ('P-05', 'Absence & Make-up', 'What happens if a student misses a lecture?', 'All lectures are recorded and uploaded to the student platform. Students may also attend a make-up session with another group if space permits.'),
  ('P-06', 'Course Deferral', 'Can a booking be deferred to a later cohort?', 'Deferral is allowed once only, at least one week before the group starts, with no extra fees.'),
  ('P-07', 'Discounts', 'Are there discounts for students or groups?', 'Yes, an extra 10% discount is available for university students (with valid student ID) or when 3 friends register together for the same course.'),
  ('P-08', 'Technical Support', 'How can trainees contact support or instructors?', 'All technical questions are answered via the batch''s dedicated WhatsApp or Telegram groups during official working hours.'),
  ('P-09', 'Requirements', 'Do trainees need to bring a personal laptop?', 'Bringing a personal laptop is preferred for hands-on practice and keeping files, though lab PCs are available at all branches for those without one.'),
  ('P-10', 'Evaluation', 'How is student performance evaluated in the diploma?', 'Evaluation is based on weekly tasks, participation in practical workshops, and the final graduation project reviewed with the instructor.');

-- 4) Check: expected 12 / 5 / 10
select
  (select count(*) from public.courses) as courses,
  (select count(*) from public.branches) as branches,
  (select count(*) from public.policies_faqs) as policies;
