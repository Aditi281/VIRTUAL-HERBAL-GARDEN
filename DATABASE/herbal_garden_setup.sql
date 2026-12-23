-- ============================================================
-- Virtual Herbal Garden - Database Setup + Sample Data
-- Generated for: Java (Spring Boot) + MySQL project
-- Run this entire file in MySQL Workbench / mysql CLI
-- ============================================================

CREATE DATABASE IF NOT EXISTS herbal_garden;
USE herbal_garden;

-- ---------------- Table: plants ----------------
DROP TABLE IF EXISTS plant_health_mapping;
DROP TABLE IF EXISTS favorites;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS plants;
DROP TABLE IF EXISTS health_problems;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS admin;

CREATE TABLE plants (
    plant_id INT PRIMARY KEY AUTO_INCREMENT,
    common_name VARCHAR(150) NOT NULL,
    scientific_name VARCHAR(150) NOT NULL,
    family VARCHAR(100),
    description TEXT,
    uses TEXT,
    benefits TEXT,
    precautions TEXT,
    image_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE health_problems (
    problem_id INT PRIMARY KEY AUTO_INCREMENT,
    problem_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE plant_health_mapping (
    mapping_id INT PRIMARY KEY AUTO_INCREMENT,
    plant_id INT NOT NULL,
    problem_id INT NOT NULL,
    FOREIGN KEY (plant_id) REFERENCES plants(plant_id) ON DELETE CASCADE,
    FOREIGN KEY (problem_id) REFERENCES health_problems(problem_id) ON DELETE CASCADE,
    UNIQUE KEY unique_mapping (plant_id, problem_id)
);

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE favorites (
    favorite_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    plant_id INT NOT NULL,
    saved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (plant_id) REFERENCES plants(plant_id) ON DELETE CASCADE,
    UNIQUE KEY unique_favorite (user_id, plant_id)
);

CREATE TABLE admin (
    admin_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL
);

-- ---------------- Insert: health_problems ----------------
INSERT INTO health_problems (problem_id, problem_name) VALUES
(1, 'Acne'),
(2, 'Anxiety'),
(3, 'Asthma'),
(4, 'Blood pressure'),
(5, 'Cholesterol'),
(6, 'Cold'),
(7, 'Constipation'),
(8, 'Cough'),
(9, 'Diabetes'),
(10, 'Diarrhea'),
(11, 'Digestion'),
(12, 'Edema'),
(13, 'Fatigue'),
(14, 'Fever'),
(15, 'Gas'),
(16, 'Hair fall'),
(17, 'Headache'),
(18, 'Heart health'),
(19, 'Immunity'),
(20, 'Inflammation'),
(21, 'Joint pain'),
(22, 'Kidney health'),
(23, 'Lactation'),
(24, 'Memory'),
(25, 'Nausea'),
(26, 'Nutrition deficiency'),
(27, 'Skin burns'),
(28, 'Skin problems'),
(29, 'Sleep'),
(30, 'Sore throat'),
(31, 'Stress'),
(32, 'Women''s health'),
(33, 'Wound healing');

-- ---------------- Insert: plants ----------------
-- Note: image_url left as a placeholder filename; update once you upload real images
INSERT INTO plants (plant_id, common_name, scientific_name, family, description, uses, benefits, precautions, image_url) VALUES
(1, 'Tulsi (Holy Basil)', 'Ocimum tenuiflorum', 'Lamiaceae', 'Tulsi (Holy Basil) (Ocimum tenuiflorum) - Lamiaceae family.', 'Traditionally used for cough, cold, and respiratory discomfort; also used as a general wellness tonic.', 'Adaptogenic and antimicrobial properties; supports immunity and stress relief.', 'May lower blood sugar; use caution alongside blood-thinning or diabetes medication; avoid excessive use in pregnancy.', 'tulsi_holy_basil.jpg'),
(2, 'Neem', 'Azadirachta indica', 'Meliaceae', 'Neem (Azadirachta indica) - Meliaceae family.', 'Applied to skin conditions and minor wounds; used traditionally as a blood purifier.', 'Antibacterial and antifungal properties; supports skin health.', 'Not recommended during pregnancy; avoid prolonged high-dose oral use, especially in children.', 'neem.jpg'),
(3, 'Aloe Vera', 'Aloe barbadensis miller', 'Asphodelaceae', 'Aloe Vera (Aloe barbadensis miller) - Asphodelaceae family.', 'Gel applied to burns and skin irritation; also taken for digestive support.', 'Soothing for skin; mild laxative effect when taken orally.', 'Oral use can cause diarrhea or cramping; avoid during pregnancy; may affect blood sugar medication.', 'aloe_vera.jpg'),
(4, 'Turmeric', 'Curcuma longa', 'Zingiberaceae', 'Turmeric (Curcuma longa) - Zingiberaceae family.', 'Used for inflammation, wound healing, and as a digestive aid.', 'Curcumin content provides antioxidant and anti-inflammatory effects.', 'High doses may cause GI upset; use caution with blood-thinning medication; avoid before surgery.', 'turmeric.jpg'),
(5, 'Ginger', 'Zingiber officinale', 'Zingiberaceae', 'Ginger (Zingiber officinale) - Zingiberaceae family.', 'Used for nausea, cold symptoms, and to support digestion.', 'Anti-nausea and anti-inflammatory properties; aids digestion.', 'Use caution in gallstone conditions; may interact with blood-thinning medication.', 'ginger.jpg'),
(6, 'Ashwagandha', 'Withania somnifera', 'Solanaceae', 'Ashwagandha (Withania somnifera) - Solanaceae family.', 'Used traditionally to support energy, resilience to stress, and general vitality.', 'Adaptogen; associated with reduced cortisol and improved energy levels.', 'Contraindicated in pregnancy; avoid in hyperthyroidism; may interact with sedative, thyroid, and immunosuppressant medication; avoid before surgery.', 'ashwagandha.jpg'),
(7, 'Amla (Indian Gooseberry)', 'Phyllanthus emblica', 'Phyllanthaceae', 'Amla (Indian Gooseberry) (Phyllanthus emblica) - Phyllanthaceae family.', 'Used for general immunity support, hair care, and digestion.', 'High natural vitamin C content; antioxidant properties.', 'May lower blood sugar; use caution alongside diabetes medication.', 'amla_indian_gooseberry.jpg'),
(8, 'Brahmi', 'Bacopa monnieri', 'Plantaginaceae', 'Brahmi (Bacopa monnieri) - Plantaginaceae family.', 'Traditionally used to support memory, focus, and calmness.', 'Nootropic and adaptogenic properties studied for cognitive support.', 'May cause GI upset; use caution with thyroid medication; avoid in pregnancy.', 'brahmi.jpg'),
(9, 'Giloy', 'Tinospora cordifolia', 'Menispermaceae', 'Giloy (Tinospora cordifolia) - Menispermaceae family.', 'Used traditionally for general immunity and to manage fever.', 'Immunomodulatory and antipyretic properties.', 'Use caution in autoimmune conditions since it may stimulate immune activity; avoid in pregnancy; some case reports note liver-related caution with prolonged high-dose use.', 'giloy.jpg'),
(10, 'Shatavari', 'Asparagus racemosus', 'Asparagaceae', 'Shatavari (Asparagus racemosus) - Asparagaceae family.', 'Traditionally used to support female reproductive health and lactation.', 'Phytoestrogenic and adaptogenic properties.', 'Use caution with hormone-sensitive conditions, diabetes medication (may lower blood sugar), thyroid medication (absorption interference), and estrogen therapy.', 'shatavari.jpg'),
(11, 'Fenugreek (Methi)', 'Trigonella foenum-graecum', 'Fabaceae', 'Fenugreek (Methi) (Trigonella foenum-graecum) - Fabaceae family.', 'Used for digestion support, lactation, and blood sugar management.', 'May help lower blood sugar and cholesterol levels.', 'Avoid large doses in pregnancy (uterine-stimulant effect reported); use caution with diabetes medication due to hypoglycemia risk.', 'fenugreek_methi.jpg'),
(12, 'Peppermint (Pudina)', 'Mentha piperita', 'Lamiaceae', 'Peppermint (Pudina) (Mentha piperita) - Lamiaceae family.', 'Used for digestive discomfort, cold symptoms, and topically for headache relief.', 'Menthol content provides a cooling, antispasmodic effect.', 'Avoid in acid reflux/GERD as it may relax the esophageal sphincter; avoid essential oil use in infants.', 'peppermint_pudina.jpg'),
(13, 'Ajwain (Carom Seeds)', 'Trachyspermum ammi', 'Apiaceae', 'Ajwain (Carom Seeds) (Trachyspermum ammi) - Apiaceae family.', 'Used for digestive discomfort, gas, and cough relief.', 'Carminative and antimicrobial properties.', 'Avoid excessive use during pregnancy; use caution alongside blood-thinning medication.', 'ajwain_carom_seeds.jpg'),
(14, 'Moringa', 'Moringa oleifera', 'Moringaceae', 'Moringa (Moringa oleifera) - Moringaceae family.', 'Used as a nutritional supplement and for general immunity and inflammation support.', 'Rich in vitamins and antioxidants.', 'Root and bark extracts are not recommended during pregnancy; may interact with thyroid medication.', 'moringa.jpg'),
(15, 'Arjuna', 'Terminalia arjuna', 'Combretaceae', 'Arjuna (Terminalia arjuna) - Combretaceae family.', 'Traditionally used as a cardiac tonic to support heart health.', 'Cardioprotective and antioxidant properties studied in modern research.', 'Use caution alongside blood pressure or heart medication; consult a doctor before combined use.', 'arjuna.jpg'),
(16, 'Cinnamon (Dalchini)', 'Cinnamomum verum', 'Lauraceae', 'Cinnamon (Dalchini) (Cinnamomum verum) - Lauraceae family.', 'Used for blood sugar management and digestive support.', 'May improve insulin sensitivity.', 'The common Cassia variety contains coumarin; high doses risk liver strain, so use caution with blood-thinning medication and avoid prolonged high-dose use.', 'cinnamon_dalchini.jpg'),
(17, 'Coriander (Dhania)', 'Coriandrum sativum', 'Apiaceae', 'Coriander (Dhania) (Coriandrum sativum) - Apiaceae family.', 'Used for digestive support, blood sugar regulation, and general detoxification.', 'Antioxidant properties; mild diuretic effect.', 'Generally considered safe; use caution with blood pressure medication due to a mild blood-pressure-lowering effect.', 'coriander_dhania.jpg'),
(18, 'Garlic', 'Allium sativum', 'Amaryllidaceae', 'Garlic (Allium sativum) - Amaryllidaceae family.', 'Used to support heart health, immunity, and cholesterol management.', 'Antimicrobial properties; may help reduce cholesterol and blood pressure.', 'Avoid high doses before surgery due to bleeding risk; use caution alongside blood-thinning medication.', 'garlic.jpg'),
(19, 'Lemongrass', 'Cymbopogon citratus', 'Poaceae', 'Lemongrass (Cymbopogon citratus) - Poaceae family.', 'Used for digestive support, stress relief, and mild fever management.', 'Antimicrobial properties; calming aroma used in traditional remedies.', 'Avoid excessive use during pregnancy; may lower blood pressure or blood sugar, so use caution with related medication.', 'lemongrass.jpg'),
(20, 'Curry Leaves', 'Murraya koenigii', 'Rutaceae', 'Curry Leaves (Murraya koenigii) - Rutaceae family.', 'Used for digestive support, hair care, and blood sugar management.', 'Antioxidant properties; may help regulate blood sugar levels.', 'Use caution alongside diabetes medication due to an additive blood-sugar-lowering effect.', 'curry_leaves.jpg'),
(21, 'Vasaka', 'Adhatoda vasica', 'Acanthaceae', 'Vasaka (Adhatoda vasica) - Acanthaceae family.', 'Traditionally used for cough, asthma, and bronchitis relief.', 'Expectorant and bronchodilator properties.', 'Avoid high doses during pregnancy; consult a doctor if already on respiratory medication.', 'vasaka.jpg'),
(22, 'Guggul', 'Commiphora wightii', 'Burseraceae', 'Guggul (Commiphora wightii) - Burseraceae family.', 'Used for cholesterol management and to support joint/arthritis comfort.', 'May help lower LDL cholesterol; anti-inflammatory properties for joints.', 'Avoid in pregnancy; may interact with thyroid medication and blood thinners; consult a doctor if already on cholesterol medication.', 'guggul.jpg'),
(23, 'Bael', 'Aegle marmelos', 'Rutaceae', 'Bael (Aegle marmelos) - Rutaceae family.', 'Used traditionally for digestive disorders and diarrhea.', 'Astringent properties that support gut health.', 'Excessive use may cause constipation; limited data on interaction with diabetes medication, so use with caution.', 'bael.jpg'),
(24, 'Punarnava', 'Boerhavia diffusa', 'Nyctaginaceae', 'Punarnava (Boerhavia diffusa) - Nyctaginaceae family.', 'Used traditionally to support kidney function and reduce fluid retention.', 'Diuretic properties; may help with mild fluid retention (edema).', 'Use caution alongside diuretic medication, as effects may add up; avoid in pregnancy without medical guidance.', 'punarnava.jpg'),
(25, 'Jatamansi', 'Nardostachys jatamansi', 'Caprifoliaceae', 'Jatamansi (Nardostachys jatamansi) - Caprifoliaceae family.', 'Used traditionally to support sleep and ease anxiety.', 'Calming properties with mild sedative effect.', 'May increase the effect of sedative medication; avoid before driving or operating machinery.', 'jatamansi.jpg'),
(26, 'Manjistha', 'Rubia cordifolia', 'Rubiaceae', 'Manjistha (Rubia cordifolia) - Rubiaceae family.', 'Used traditionally for skin health and as a general blood purifier.', 'Antioxidant properties; supports skin clarity.', 'Limited safety data in pregnancy; consult a doctor before prolonged use.', 'manjistha.jpg'),
(27, 'Licorice (Mulethi)', 'Glycyrrhiza glabra', 'Fabaceae', 'Licorice (Mulethi) (Glycyrrhiza glabra) - Fabaceae family.', 'Used for cough relief and to soothe a sore throat.', 'Demulcent and expectorant properties, soothing for the throat.', 'Prolonged or high-dose use can raise blood pressure and lower potassium levels; avoid in hypertension, kidney/heart/liver disease, and pregnancy; avoid combining with diuretics or corticosteroids.', 'licorice_mulethi.jpg'),
(28, 'Bitter Gourd (Karela)', 'Momordica charantia', 'Cucurbitaceae', 'Bitter Gourd (Karela) (Momordica charantia) - Cucurbitaceae family.', 'Used traditionally to help manage blood sugar levels.', 'May help lower blood glucose levels.', 'Can cause hypoglycemia if combined with diabetes medication; avoid in pregnancy as it may stimulate uterine contractions.', 'bitter_gourd_karela.jpg'),
(29, 'Hibiscus', 'Hibiscus rosa-sinensis', 'Malvaceae', 'Hibiscus (Hibiscus rosa-sinensis) - Malvaceae family.', 'Used for hair care and to support scalp health.', 'Traditionally used in hair oils; may promote hair growth.', 'Hibiscus tea/extract may lower blood pressure, so use caution alongside blood pressure medication.', 'hibiscus.jpg'),
(30, 'Chamomile', 'Matricaria chamomilla', 'Asteraceae', 'Chamomile (Matricaria chamomilla) - Asteraceae family.', 'Used for sleep support, mild anxiety relief, and digestive comfort.', 'Calming properties with a mild antispasmodic effect for digestion.', 'May cause allergic reactions in people sensitive to ragweed or daisies; use caution alongside blood-thinning medication.', 'chamomile.jpg');

-- ---------------- Insert: plant_health_mapping ----------------
INSERT INTO plant_health_mapping (plant_id, problem_id) VALUES
(1, 8),
(1, 6),
(1, 31),
(1, 19),
(2, 28),
(2, 1),
(2, 33),
(3, 27),
(3, 11),
(3, 7),
(4, 20),
(4, 11),
(4, 21),
(5, 25),
(5, 6),
(5, 11),
(6, 31),
(6, 13),
(6, 19),
(7, 19),
(7, 11),
(7, 16),
(8, 24),
(8, 2),
(8, 31),
(9, 19),
(9, 14),
(10, 32),
(10, 23),
(11, 11),
(11, 9),
(11, 23),
(12, 11),
(12, 17),
(12, 6),
(13, 11),
(13, 15),
(13, 8),
(14, 19),
(14, 26),
(15, 18),
(15, 4),
(16, 9),
(16, 11),
(17, 11),
(17, 9),
(18, 18),
(18, 19),
(18, 5),
(19, 11),
(19, 31),
(19, 14),
(20, 11),
(20, 9),
(20, 16),
(21, 8),
(21, 3),
(21, 6),
(22, 5),
(22, 21),
(23, 11),
(23, 10),
(24, 22),
(24, 12),
(25, 29),
(25, 2),
(25, 31),
(26, 28),
(26, 1),
(27, 8),
(27, 30),
(28, 9),
(29, 16),
(30, 29),
(30, 2),
(30, 11);

-- ---------------- Sample admin account ----------------
-- Password below is a placeholder plain string 'admin123' shown ONLY for local testing.
-- In your Spring Boot app, generate a BCrypt hash instead: new BCryptPasswordEncoder().encode("admin123")
-- and paste that hash here instead of plain text before running.
INSERT INTO admin (username, password_hash) VALUES ('admin', 'REPLACE_WITH_BCRYPT_HASH');

-- ---------------- Quick verification queries ----------------
-- SELECT COUNT(*) FROM plants;                         -- should return 30
-- SELECT * FROM plants WHERE common_name LIKE '%Tulsi%';
-- SELECT p.common_name, COUNT(*) AS match_score
-- FROM plants p
-- JOIN plant_health_mapping m ON p.plant_id = m.plant_id
-- JOIN health_problems h ON m.problem_id = h.problem_id
-- WHERE h.problem_name IN ('Cough', 'Cold')
-- GROUP BY p.plant_id
-- ORDER BY match_score DESC;