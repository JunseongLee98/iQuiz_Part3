//
//  Quiz.swift
//  iQuiz
//
//  In-memory quiz topic model. Will be replaced with HTTP-fetched data in Part 2.
//

import UIKit

struct Quiz {
    let title: String       // Up to 30 characters for display
    let description: String  // Short description sentence
    let iconName: String    // SF Symbol or asset name for icon
    let questions: [QuizQuestion]
}

struct QuizQuestion {
    let text: String
    let answers: [String]  // Index of correct answer is in correctIndex
    let correctIndex: Int
}

/// In-memory quiz topics for Part 1 testing.
enum QuizRepository {
    static var quizzes: [Quiz] = [
        Quiz(
            title: "Mathematics",
            description: "Test your math skills with numbers and equations.",
            iconName: "function",
            questions: [
                QuizQuestion(text: "What is 2 + 2?", answers: ["3", "4", "5", "6"], correctIndex: 1),
                QuizQuestion(text: "What is 10 − 3?", answers: ["5", "6", "7", "8"], correctIndex: 2),
                QuizQuestion(text: "What is 3 × 4?", answers: ["10", "11", "12", "13"], correctIndex: 2),
            ]
        ),
        Quiz(
            title: "Marvel Super Heroes",
            description: "How well do you know Earth's mightiest heroes?",
            iconName: "star.fill",
            questions: [
                QuizQuestion(text: "What is Iron Man's real name?", answers: ["Bruce Wayne", "Tony Stark", "Steve Rogers", "Peter Parker"], correctIndex: 1),
                QuizQuestion(text: "What is Captain America's shield made of?", answers: ["Steel", "Vibranium", "Adamantium", "Titanium"], correctIndex: 1),
                QuizQuestion(text: "Who is the God of Thunder?", answers: ["Loki", "Odin", "Thor", "Heimdall"], correctIndex: 2),
            ]
        ),
        Quiz(
            title: "Science",
            description: "Explore biology, chemistry, and physics.",
            iconName: "atom",
            questions: [
                QuizQuestion(text: "What is the chemical symbol for water?", answers: ["H2O", "CO2", "NaCl", "O2"], correctIndex: 0),
                QuizQuestion(text: "How many planets are in our solar system?", answers: ["7", "8", "9", "10"], correctIndex: 1),
                QuizQuestion(text: "What is the powerhouse of the cell?", answers: ["Nucleus", "Mitochondria", "Ribosome", "Golgi apparatus"], correctIndex: 1),
            ]
        )
    ]
}
