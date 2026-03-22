-- EX 1. usando LEFT OUTER JOIN para listar todos os instrutores e a quantidade de cursos que cada um leciona, incluindo aqueles que não lecionam nenhum curso.
SELECT instructor.ID, instructor.name, COUNT (teaches.course_id) AS "Number of sections"
FROM instructor
LEFT OUTER JOIN teaches
ON instructor.ID = teaches.ID
GROUP BY instructor.ID, instructor.name

--EX 2. Mesma consulta do EX 1, mas usando Subconsulta escalar
SELECT instructor.ID, instructor.name, 
    (SELECT COUNT(teaches.course_id)
    FROM teaches
    WHERE instructor.ID = teaches.ID) AS "Number of sections"   
FROM instructor

-- EX 3. 
SELECT section.course_id,
       section.sec_id,
       teaches.ID,
       section.semester,
       section.year,
       COALESCE(instructor.name, '-') AS name
FROM section
LEFT JOIN teaches
    ON section.course_id = teaches.course_id
   AND section.sec_id = teaches.sec_id
   AND section.year = teaches.year
   AND section.semester = teaches.semester
LEFT JOIN instructor
    ON teaches.ID = instructor.ID
WHERE section.semester = 'Spring'
  AND section.year = 2010;

  -- EX. 4
SELECT
    t.ID,
    s.name,
    t.course_id,
    c.title,
    c.dept_name,
    t.grade,
    c.credits,
    CASE t.grade
        WHEN 'A+' THEN 4.0
        WHEN 'A'  THEN 3.7
        WHEN 'A-' THEN 3.4
        WHEN 'B+' THEN 3.1
        WHEN 'B'  THEN 2.7
        WHEN 'B-' THEN 2.3
        WHEN 'C+' THEN 2.0
        WHEN 'C'  THEN 1.7
        WHEN 'C-' THEN 1.3
        WHEN 'D'  THEN 1.0
        ELSE 0.0
    END AS points,
    c.credits * CASE t.grade
        WHEN 'A+' THEN 4.0
        WHEN 'A'  THEN 3.7
        WHEN 'A-' THEN 3.4
        WHEN 'B+' THEN 3.1
        WHEN 'B'  THEN 2.7
        WHEN 'B-' THEN 2.3
        WHEN 'C+' THEN 2.0
        WHEN 'C'  THEN 1.7
        WHEN 'C-' THEN 1.3
        WHEN 'D'  THEN 1.0
        ELSE 0.0
    END AS pontos_totais
FROM takes t
JOIN student s ON s.ID = t.ID
JOIN course c ON c.course_id = t.course_id
WHERE t.grade IS NOT NULL
ORDER BY t.ID, t.course_id;

-- EX. 5 - criando uma view a partir do ex 4, para facilitar consultas futuras sobre o coeficiente de rendimento dos alunos.
CREATE VIEW coeficiente_rendimento AS
SELECT
    t.ID,
    s.name,
    t.course_id,
    c.title,
    c.dept_name,
    t.grade,
    c.credits,
    CASE t.grade
        WHEN 'A+' THEN 4.0
        WHEN 'A'  THEN 3.7
        WHEN 'A-' THEN 3.4
        WHEN 'B+' THEN 3.1
        WHEN 'B'  THEN 2.7
        WHEN 'B-' THEN 2.3
        WHEN 'C+' THEN 2.0
        WHEN 'C'  THEN 1.7
        WHEN 'C-' THEN 1.3
        WHEN 'D'  THEN 1.0
        ELSE 0.0
    END AS points,
    c.credits * CASE t.grade
        WHEN 'A+' THEN 4.0
        WHEN 'A'  THEN 3.7
        WHEN 'A-' THEN 3.4
        WHEN 'B+' THEN 3.1
        WHEN 'B'  THEN 2.7
        WHEN 'B-' THEN 2.3
        WHEN 'C+' THEN 2.0
        WHEN 'C'  THEN 1.7
        WHEN 'C-' THEN 1.3
        WHEN 'D'  THEN 1.0
        ELSE 0.0
    END AS pontos_totais
FROM takes t
JOIN student s ON s.ID = t.ID
JOIN course c ON c.course_id = t.course_id
WHERE t.grade IS NOT NULL;

-- Consultando a view criada
SELECT *
FROM coeficiente_rendimento
ORDER BY ID, course_id;
