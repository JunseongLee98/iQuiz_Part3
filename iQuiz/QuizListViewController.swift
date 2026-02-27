//
//  QuizListViewController.swift
//  iQuiz
//
//  Displays a TableView of quiz topics with icon, title, and short description.
//

import UIKit

final class QuizListViewController: UITableViewController {

    private let cellReuseId = "QuizCell"
    private var quizzes: [Quiz] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "iQuiz"
        quizzes = QuizRepository.quizzes
        setupToolbar()
    }

    private func setupToolbar() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Settings",
            style: .plain,
            target: self,
            action: #selector(showSettings)
        )
    }

    @objc private func showSettings() {
        let alert = UIAlertController(
            title: "Settings",
            message: "Settings go here",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    // MARK: - Table view data source

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        quizzes.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: cellReuseId)
            ?? UITableViewCell(style: .subtitle, reuseIdentifier: cellReuseId)
        let quiz = quizzes[indexPath.row]
        cell.textLabel?.text = String(quiz.title.prefix(30))
        cell.detailTextLabel?.text = quiz.description
        cell.imageView?.image = UIImage(systemName: quiz.iconName)
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        72
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let quiz = quizzes[indexPath.row]
        let startQuiz = { [weak self] in
            let questionVC = QuestionViewController(quiz: quiz, questionIndex: 0, correctCount: 0)
            self?.navigationController?.pushViewController(questionVC, animated: true)
        }
        if showSwipeHintIfNeeded(completion: startQuiz) {
            return  // Alert shown; will push on dismiss
        }
        startQuiz()
    }

    /// Returns true if the hint alert was shown (caller should not push immediately).
    private func showSwipeHintIfNeeded(completion: @escaping () -> Void) -> Bool {
        let key = "hasSeenSwipeHint"
        guard !UserDefaults.standard.bool(forKey: key) else { return false }
        UserDefaults.standard.set(true, forKey: key)
        let alert = UIAlertController(
            title: "Swipe Gestures",
            message: "Swipe right to submit or go to next. Swipe left to quit the quiz and return to topics.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Got it!", style: .default) { _ in completion() })
        present(alert, animated: true)
        return true
    }
}
