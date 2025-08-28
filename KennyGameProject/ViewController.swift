//
//  ViewController.swift
//  KennyGameProject
//
//  Created by Mehmet Kadir Güngör on 28.08.2025.
//

import UIKit

class ViewController: UIViewController {
    
    var timer = Timer()
    var kennyTimer = Timer()
    var score = 0
    var counter = 0
    var isActive = true
    var highScoree = 0
    
    
    @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet weak var highscoreLabel: UILabel!
    @IBOutlet weak var kennyImage: UIImageView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        highScoree = UserDefaults.standard.integer(forKey: "highscore")
        
        highscoreLabel.text = "Highscore: \(highScoree)"
        
        kennyImage.isUserInteractionEnabled = true
        
        let gestureRecognizer = UITapGestureRecognizer(target:self , action: #selector(handleTap))
        
        kennyImage.addGestureRecognizer(gestureRecognizer)
        
        counter = 10
        timeLabel.text = "\(counter)"
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(timerFunction), userInfo: nil, repeats: true)
        
        kennyTimer = Timer.scheduledTimer(timeInterval: 0.5, target: self, selector: #selector(moveKenny), userInfo: nil, repeats: true)
        
        moveKenny()
    }
    
    @objc func timerFunction(){
        timeLabel.text = "\(counter)"
        counter -= 1
        if counter < 0{
            timer.invalidate()
            kennyTimer.invalidate()
            isActive = false
            highScore()
            makeAlert(titleInput:"Time's Up", messageInput:"Do you want to play again?")
        }
        
    }
    
    @objc func handleTap(){
        
        if isActive == true{
            score += 1
            scoreLabel.text = "Score: \(score)"
        }
        
    }

    @objc func moveKenny(){
        let topMargin = timeLabel.frame.maxY + 20
        let bottomMargin = highscoreLabel.frame.minY - kennyImage.frame.height - 20

        let sizeX = view.frame.size.width - kennyImage.frame.width
        
        let sizeY = bottomMargin - topMargin
            
        let randomX = CGFloat.random(in: 0...sizeX)
        let randomY = CGFloat.random(in: topMargin...topMargin + sizeY)
            
        kennyImage.frame.origin = CGPoint(x: randomX, y: randomY)


    }
    
    
    @objc func highScore(){
        
        highScoree = UserDefaults.standard.integer(forKey: "highscore")
        
        if score > highScoree {
            UserDefaults.standard.set(score, forKey: "highscore")
            highscoreLabel.text = "Highscore: \(score)"
        }
        else{
            highscoreLabel.text = "Highscore: \(highScoree)"
        }
    }
    
    
    func makeAlert(titleInput:String, messageInput:String){
        let alert = UIAlertController(title: titleInput, message:messageInput, preferredStyle: UIAlertController.Style.alert)
        
        let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.cancel, handler: nil)
        
        let restartButton = UIAlertAction(title: "Restart", style: UIAlertAction.Style.default) { (UIAlertAction) in
            self.restartGame()
        }
        
        alert.addAction(restartButton)
        alert.addAction(okButton)
        self.present(alert, animated: true, completion:nil)

}
        
    
    func restartGame(){
        score = 0
        scoreLabel.text = "Score :\(score)"
        
        counter = 10
        timeLabel.text = "\(counter)"
        
        isActive = true
        
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(timerFunction), userInfo: nil, repeats: true)
        
        kennyTimer = Timer.scheduledTimer(timeInterval: 0.8, target: self, selector: #selector(moveKenny), userInfo: nil, repeats: true)
        
    }
}

