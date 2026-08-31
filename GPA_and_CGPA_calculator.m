clc;
clear;
close all;

% 1. STUDENT DETAILS
fprintf('       GPA AND CGPA CALCULATOR\n');
fprintf('Bachelor of Water Resources Engineering\n');
studentName = input('Enter your name: ', 's');
regNo = input('Enter registration number: ', 's');
yearOfStudy = input('Enter your year of study (1-4): ');
currentSemester = input('Enter your current semester (1-2): ');

% 2. PROGRAMME CURRICULUM
curriculum = cell(4,2);
% year 1 sem 1
curriculum{1,1} = {
    'WAR1101','Engineering Mathematics 1',4;
    'WAR1102','Engineering Mechanics I',4;
    'WAR1103','Circuits Theory',4;
    'WAR1104','Computer Applications',3;
    'WAR1105','Engineering Drawing',4;
    'WAR1106','Communication Skills',3;
    'WAR1107','Sustainable Water Resources & Engineering',4
    };
% year 1 sem 2
curriculum{1,2} = {
    'WAR1201','Engineering Mathematics II',4;
    'WAR1202','Computer Aided Design',3;
    'WAR1203','Thermodynamics',4;
    'WAR1204','Fluid Mechanics I',4;
    'WAR1205','Environmental Science',4;
    'WAR1206','Surveying for Engineers',3
    };
% year 2 sem 1
curriculum{2,1} = {
    'WAR2101','Engineering Mathematics III',4;
    'WAR2102','Engineering Geology',4;
    'WAR2103','Hydrology I',4;
    'WAR2104','Mechanics of Materials',4;
    'WAR2105','Soil Mechanics',4;
    'WAR2106','Computer Programming',4
    };
% year 2 sem 2
curriculum{2,2} = {
    'WAR2201','Theory of Structure',4;
    'WAR2202','Electrical Devices and Machines',4;
    'WAR2203','Water Treatment',4;
    'WAR2204','Engineering Hydraulics',4;
    'WAR2205','Material Science',4;
    'WAR2206','Hydrology II',4
    };
% year 3 sem 1
curriculum{3,1} = {
    'WAR3101', 'Design of Water Supply Systems', 4;
    'WAR3102', 'GIS and Remote sensing', 4;
    'WAR3103', 'Waste Water Treatment', 4;
    'WAR3104', 'Hydrology III', 4;
    'WAR3105', 'Foundation Engineering', 4;
    'WAR3106', 'Quantitative Surveying', 4
    };
% year 3 sem 2
curriculum{3,2} = {
    'WAR3201', 'Hydro Information and Smart Water Systems', 4;
    'WAR3202', 'Ground Water Development And Management', 4;
    'WAR3203', 'Design of Steel and Concrete Structures', 4;
    'WAR3204', 'Irrigation and Drainage Engineering', 4;
    'WAR3205', 'Research Methods And Engineering Project I', 3;
    'WAR3206', 'Entrepreneurship And Business Management', 3
    };
% year 4 sem 1
curriculum{4,1} = {
    'WAR4101', 'Engineering Project I', 2;
    'WAR4102', 'Planning and Development of Hydropower', 4;
    'WAR4103', 'Public Health and Sanitation Engineering', 4;
    'WAR4104', 'Engineering Ethics', 4;
    'WAR4105', 'Integrated Water Resources Management', 3;
    'WAR4106', 'Urban Drainage', 3
    };
% year 4 sem 2
curriculum{4,2} = {
    'WAR4201', 'Engineering Project II', 4;
    'WAR4202', 'Construction Management', 4;
    'WAR4203', 'Design of Hydropower Structures', 4;
    'WAR4204', 'Environmental Engineering', 3;
    'WAR4205', 'Intergrated Water Resource Management', 3;
    'WAR4206', 'Renewable Energy Technologies', 3
    };

% 3. PREPARE GPA STORAGE
semesterGPA = NaN(4,2);
totalWeightedPoints = 0;
totalCreditUnits = 0;

%% 4. PROCESS EACH YEAR AND SEMESTER
for year = 1:yearOfStudy
    if year == yearOfStudy
        lastSemester = currentSemester;
    else
        lastSemester = 2;
    end
    for sem = 1:lastSemester
        courses = curriculum{year,sem};
        numCourses = size(courses,1);
        semesterWeightedPoints = 0;
        semesterCreditUnits = 0;
        fprintf('YEAR %d - SEMESTER %d\n',year,sem);
        fprintf('Enter the marks for each course.\n');

%% 5. ENTER MARKS FOR EACH COURSE
        for c = 1:numCourses
            courseCode = courses{c,1};
            courseName = courses{c,2};
            creditUnit = courses{c,3};
            prompt = sprintf('%s - %s (%g CU): ', ...
                courseCode,courseName,creditUnit);
            markText = input(prompt,'s');
          % Blank mark becomes zero
            if isempty(markText)
                mark = 0;
            else
                mark = str2double(markText);
            end
           
%% 6. CONVERT MARK TO GRADE AND GRADE POINT
            if mark >= 80
                grade = 'A';
                gradePoint = 5.0;
            elseif mark >= 75
                grade = 'B+';
                gradePoint = 4.5;
            elseif mark >= 70
                grade = 'B';
                gradePoint = 4.0;
            elseif mark >= 65
                grade = 'B-';
                gradePoint = 3.5;
            elseif mark >= 60
                grade = 'C+';
                gradePoint = 3.0;
            elseif mark >= 55
                grade = 'D+';
                gradePoint = 2.5;
            elseif mark >= 50
                grade = 'D';
                gradePoint = 2.0;
            else
                grade = 'F';
                gradePoint = 0;
            end

%% 7. CALCULATE WEIGHTED POINTS
            weightedPoints = creditUnit * gradePoint;
            semesterWeightedPoints = ...
                semesterWeightedPoints + weightedPoints;
            semesterCreditUnits = ...
                semesterCreditUnits + creditUnit;
            fprintf('    Mark: %.1f   Grade: %s   GP: %.1f\n', ...
                mark,grade,gradePoint);
        end

%% 8. CALCULATE SEMESTER GPA
        semesterGPA(year,sem) = ...
            semesterWeightedPoints / semesterCreditUnits;
       
%% 9. ADD TO CGPA TOTAL
        totalWeightedPoints = ...
            totalWeightedPoints + semesterWeightedPoints;
        totalCreditUnits = ...
            totalCreditUnits + semesterCreditUnits;
        fprintf('Semester GPA: %.2f\n', ...
            semesterGPA(year,sem));
    end
end

%% 10. CALCULATE CGPA
CGPA = totalWeightedPoints / totalCreditUnits;

%% 11. DETERMINE CLASSIFICATION
if CGPA >= 4.40
    classification = 'FIRST CLASS';
elseif CGPA >= 3.60
    classification = 'SECOND CLASS UPPER';
elseif CGPA >= 2.80
    classification = 'SECOND CLASS LOWER';
elseif CGPA >= 2.00
    classification = 'PASS (THIRD CLASS)';
else
    classification = 'FAIL';
end

%% 12. DISPLAY FINAL RESULTS
fprintf(' \n')
fprintf('              FINAL RESULTS\n');
fprintf('Student Name: %s\n',studentName);
fprintf('Registration Number: %s\n',regNo);
fprintf('Programme: Bachelor of Water Resources Engineering\n');
fprintf(' \n')
fprintf('TOTAL CREDIT UNITS: %.2f\n', ...
    totalCreditUnits);
fprintf('TOTAL WEIGHTED POINTS: %.2f\n', ...
    totalWeightedPoints);
fprintf('CGPA: %.2f\n',CGPA);
fprintf('CLASSIFICATION: %s\n',classification);