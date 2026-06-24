

-- 1. Selezionare tutti gli studenti iscritti al Corso di Laurea in Economia 

SELECT `students`.`id`, `students`.`name`, `students`.`surname`,  `degrees`.`name` AS `degree_name`
FROM `students`
JOIN `degrees` ON `students`.`degree_id` = `degrees`.`id`
WHERE `degrees`.`name` = 'Corso di Laurea in Economia'; 

-- 2. Selezionare tutti i Corsi di Laurea Magistrale del Dipartimento di Neuroscienze

SELECT `degrees`.`name`, `degrees`.`level`, `departments`.`name` AS `departments_name`
FROM `degrees`
JOIN `departments` ON `degrees`.`department_id` = `departments`.`id` 
WHERE `degrees`.`level` = 'magistrale' AND `departments`.`name` = 'Dipartimento di Neuroscienze'; 

-- 3. Selezionare tutti i corsi in cui insegna Fulvio Amato (id=44)

SELECT `courses`.`name`, `course_teacher`.`teacher_id`
FROM `courses`
JOIN `course_teacher` ON `courses`.`id` = `course_teacher`.`course_id`
WHERE `course_teacher`.`teacher_id` = 44;

-- 4. Selezionare tutti gli studenti con i dati relativi al corso di laurea a cui sono iscritti e il relativo dipartimento, in ordine alfabetico per cognome e nome 

SELECT `students`.`name`, `students`.`surname`, `students`.`email`, `degrees`.`name` AS `degree_name`, `departments`.`name` AS `departments_name`
FROM `students`
JOIN `degrees` ON `students`.`degree_id` = `degrees`.`id`
JOIN `departments` ON `degrees`.`department_id` = `departments`.`id`
ORDER BY  `students`.`surname`, `students`.`name`; 

-- 5. Selezionare tutti i corsi di laurea con i relativi corsi e insegnanti 

SELECT `degrees`.`name`, `courses`.`name` AS `course_name`, `teachers`.`surname` AS `teacher_surname`, `teachers`.`name` AS `teacher_name`
FROM `courses`
JOIN `degrees` ON `degrees`.`id` = `courses`.`degree_id` 
JOIN `course_teacher` ON `course_teacher`.`course_id` = `courses`.`id`
JOIN `teachers` ON `course_teacher`.`teacher_id` = `teachers`.`id` 


-- 6. Selezionare tutti i docenti che insegnano nel Dipartimento di Matematica 

SELECT DISTINCT `teachers`.`surname`, `teachers`.`name`, `departments`.`name` AS `department_name`
FROM `teachers`
JOIN `course_teacher` ON `course_teacher`.`teacher_id` = `teachers`.`id`
JOIN `courses` ON `course_teacher`.`course_id` = `courses`.`id`
JOIN `degrees` ON `degrees`.`id` = `courses`.`degree_id` 
JOIN `departments` ON `degrees`.`department_id` = `departments`.`id` 
WHERE `departments`.`name` = 'Dipartimento di Matematica' 











