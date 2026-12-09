// student data

const students = [
    { id: "s001", name: "Alice",
        courses: ["CS101", "CS102", "MATH101", "MATH201"],
        grades: [95, 85, 90, 80] },
    { id: "s002", name: "Bob",
        courses: ["CS101", "MATH101", "CS102"],
        grades: [75, 65, 55] },
    { id: "s003", name: "Charlie",
        courses: ["CS101", "CS102", "CS201", "MATH101", "MATH201"],
        grades: [88, 92, 85, 78, 90] },
    { id: "s004", name: "Diana",
        courses: ["CS101", "MATH101"],
        grades: [50, 70] }
];
const prerequisites = {
    CS101: [], CS102: ["CS101"], CS201: ["CS101"],
    CS202: ["CS102"], CS301: ["CS102", "CS201"],
    CS302: ["CS102", "MATH201"], CS303: ["CS302", "MATH201"],
    MATH101: [], MATH201: ["MATH101"], WEB101: []
};

function getStudent(id) {
    return students.find(student => student.id === id);
}

function calculateAverage(grades) {
    if (grades.length === 0) return 0;

    let sum = 0;
    for (let grade of grades) {
        sum += grade;
    }

    return sum / grades.length;
}

function gradePoints(grade) {
    if (grade >= 90) return 4.0;
    else if (grade >= 80) return 3.0;
    else if (grade >= 70) return 2.0;
    else if (grade >= 60) return 1.0;
    else return 0.0;
}

function calculateGPA(grades) {
    if (grades.length === 0) return 0;

    let totalPoints = 0;

    for (let grade of grades) {
        totalPoints += gradePoints(grade);
    }

    return totalPoints / grades.length;
}


function showInformation() {
    const studentId = document.querySelector("#select-student").value;
    const student = getStudent(studentId);

    const studentGrades = document.querySelector("#student-grades");
    const studentAverage = document.querySelector("#student-average");
    const studentGPA = document.querySelector("#student-gpa");
    const studentFailedCourses = document.querySelector("#student-failed-courses");

    studentGrades.textContent = ""; 
    studentAverage.textContent = " ";

    if (student === undefined) {
        studentGrades.textContent = "Student not found";
        studentAverage.textContent = "Student not found";
        studentGPA.textContent = "Student not found";
    }

    const failedCourses = [];
    for (let i = 0; i < student.courses.length; i++) {
        const item = document.createElement("li");
        item.textContent = `${student.courses[i]}: ${student.grades[i]}`;
        studentGrades.appendChild(item);

        if (student.grades[i] < 60) {
            failedCourses.push(student.courses[i]);
        }
}
    studentGrades.textContent = `Grades: ${student.courses.map((course, index) => `${course}: ${student.grades[index]}`).join(", ")}`;
    studentAverage.textContent = `Average: ${calculateAverage(student.grades).toFixed(2)}`;
    studentGPA.textContent = `GPA: ${calculateGPA(student.grades).toFixed(2)}`;
    studentFailedCourses.textContent = failedCourses.length > 0 ? `Failed Courses: ${failedCourses.join(", ")}` : "No failed courses.";
    document.querySelector("#student-information").hidden = false;

}

function hasPassed(student, course) {
    const index = student.courses.indexOf(course);
    if (index === -1) return false;
    const grade = student.grades[index];
    return grade >= 60;
}

function checkEligibility(student, course) {
    if (student === undefined) return [false, "Student not found"];
    if (prerequisites[course] === undefined) return [false, "Course not found"];

    const missingPrerequisites = prerequisites[course].filter(prereq => !hasPassed(student, prereq));

    if (missingPrerequisites.length > 0) {
        return [false, `Not eligible; missing: ${missingPrerequisites.join(" and ")}`];
    } else {
        return [true, `Student is eligible for ${course}.`];
    }
}

// add button listener to show information.

document.querySelector("#show-student-information").addEventListener("click", function(event) {
    event.preventDefault;
    showInformation();
});

document.querySelector("#check-eligibility").addEventListener("click", function(event) {
    event.preventDefault;
    const studentId = document.querySelector("#select-student").value;
    const course = document.querySelector("#select-course").value;
    const eligibility_result = document.querySelector("#eligibility-result");
    const [isEligible, message] = checkEligibility(getStudent(studentId), course);

    eligibility_result.textContent = message;
    eligibility_result.className = isEligible ? "success" : "failure";
});
