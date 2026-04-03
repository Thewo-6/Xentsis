//
//  ViewController.swift
//  Xentsis
//
//  Created by Max Ally Wolf THERESIAS on 2026/3/29.
//

import UIKit
import CoreML
import Vision

class ViewController: UIViewController {

    @IBOutlet weak var textField: UITextField!
    @IBOutlet weak var sentimentLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func predictButtonPressed(_ sender: UIButton) {
        guard let query = textField.text, !query.isEmpty else {
            sentimentLabel.text = "Please enter a search term"
            return
        }
        // Disable button and show loading state
        sender.isEnabled = false
        sentimentLabel.text = "⏱️"
        Task {
            do {
                let tweets = try await XAPIManager.shared.searchTweets(query: query)
                // Prepare Core ML inputs
                let inputs = tweets.map { SentimentClassifierInput(text: $0.text) }
                let model = try SentimentClassifier(configuration: MLModelConfiguration())
                let outputs = try model.predictions(inputs: inputs)
                
                let labels = outputs.map { $0.label }
                var sentimentScore = 0
                for label in labels {
                    if label == "Pos" {
                        sentimentScore += 1
                    } else if label == "Neg" {
                        sentimentScore -= 1
                    }
                }
                await MainActor.run {
                    updateSentimentLabel(with: sentimentScore)
                    sender.isEnabled = true
                }
            } catch {
                print("Error in fetching tweets: \(error.localizedDescription)")
                print("Full error: \(error)")
            }
        }
    }
    
    private func updateSentimentLabel(with sentiment: Int) {
        let sentimentText: String
        
        switch sentiment {
        case 30...:
            sentimentText = "😍"
        case 20..<30:
            sentimentText = "😊"
        case 0..<20:
            sentimentText = "😀"
        case 0:
            sentimentText = "😐"
        case -10 ..< 0:
            sentimentText = "😕"
        case -20 ..< -10:
            sentimentText = "☹️"
        case -100 ..< -20:
            sentimentText = "😠"
        default:
            sentimentText = "😡"
        }
        
        sentimentLabel.text = sentimentText
    }
    
}

extension ViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        predictButtonPressed(UIButton())
        return true
    }
}
