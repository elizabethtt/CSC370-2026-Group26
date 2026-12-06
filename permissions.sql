-- Restricted user accounts view
CREATE VIEW study_spot_reviewer.public_user_info AS
SELECT user_id, name, date_joined
FROM study_spot_reviewer.users;

-- Restricted study spots view
CREATE VIEW study_spot_reviewer.spot_summaries AS
SELECT
    ss.spot_id,
    ss.name AS study_spot,
    ss.type,
    COUNT(r.review_id) AS review_count,
    ROUND(AVG(r.rating), 2) AS average_rating,
    ROUND(AVG(r.outlet_availability), 2) AS average_outlet_availability,
    ROUND(AVG(r.noise_level), 2) AS average_noise_level
FROM study_spot_reviewer.study_spots AS ss
LEFT JOIN study_spot_reviewer.reviews AS r
ON ss.spot_id = r.spot_id
GROUP BY ss.spot_id, ss.name, ss.type;

-- Role-based user permissions
CREATE ROLE 'admin_access';
CREATE ROLE 'user_access';
CREATE ROLE 'guest_access';

-- Administrator: full access
GRANT ALL PRIVILEGES ON study_spot_reviewer.* TO 'admin_access';

-- Users: read study spots and create/read reviews;
GRANT SELECT, INSERT ON study_spot_reviewer.reviews TO 'user_access';
GRANT SELECT ON study_spot_reviewer.public_user_info TO 'user_access';
GRANT SELECT ON study_spot_reviewer.spot_summaries TO 'user_access';

-- Guests: read study spots and reviews
GRANT SELECT ON study_spot_reviewer.reviews TO 'guest_access';
GRANT SELECT ON study_spot_reviewer.public_user_info TO 'guest_access';
GRANT SELECT ON study_spot_reviewer.spot_summaries TO 'guest_access';

-- Create accounts
CREATE USER 'admin'@'localhost' IDENTIFIED BY 'pass';
CREATE USER 'user'@'localhost' IDENTIFIED BY 'pass';
CREATE USER 'guest'@'localhost' IDENTIFIED BY 'pass';

-- Grant access to accounts
GRANT 'admin_access' TO 'admin'@'localhost';
GRANT 'user_access' TO 'user'@'localhost';
GRANT 'guest_access' TO 'guest'@'localhost';

-- Set roles automatically
SET DEFAULT ROLE ALL TO 'admin'@'localhost';
SET DEFAULT ROLE ALL TO 'user'@'localhost';
SET DEFAULT ROLE ALL TO 'guest'@'localhost';
