
import UIKit

class ViewController: UIViewController {
    
    
    @IBOutlet weak var chooseModeControl: UISegmentedControl!
    
    @IBOutlet weak var RPSTitle: UILabel!
    
    @IBOutlet weak var RPSImageFirst: UIImageView!
    @IBOutlet weak var RPSImageSecond: UIImageView!
    
    @IBOutlet weak var imageVersus: UIImageView!
    
    @IBOutlet weak var playButton: UIButton!
    
    
    @IBOutlet weak var rockButton: UIButton!
    @IBOutlet weak var paperButton: UIButton!
    @IBOutlet weak var scissorsButton: UIButton!
    @IBOutlet weak var chooseItemLabel: UILabel!
    
    @IBOutlet weak var winsLabel: UILabel!
    @IBOutlet weak var lossesLabel: UILabel!
    @IBOutlet weak var tiesLabel: UILabel!
    @IBOutlet weak var isWinLabel: UILabel!
    
    let images: [UIImage?] = [
        UIImage(named: "rock"),
        UIImage(named: "paper"),
        UIImage(named: "scissors")
    ]
    
    enum GameItem: String {
        case rock
        case paper
        case scissors
    }
    
    enum GameMode {
        case automatic
        case manual
    }
    
    var wins: Int = 0
    var losses: Int = 0
    var ties: Int = 0
    var playerAIndex: Int = 0
    var playerBIndex: Int = 0
    var isWin: Bool = false
    
    var mode: GameMode = .automatic
    var choosedItem: GameItem?
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        RPSTitle.text = "Rock-Paper-Scissors"
        rockButton.isHidden = true
        paperButton.isHidden = true
        scissorsButton.isHidden = true
        chooseItemLabel.isHidden = true
        
        playButton.isEnabled = true
    }
    
    @IBAction func chooseModeFunction(_ sender: UISegmentedControl) {
        if sender.selectedSegmentIndex == 0{
            mode = .automatic
            hideButtons()
            playButton.isEnabled = true
            
            nullifyResults()
            display()
        }
        else{
            mode = .manual
            showButtons()
            playButton.isEnabled = false
            
            nullifyResults()
            display()
        }
    }
    
    func nullifyResults(){
        wins = 0
        losses = 0
        ties = 0
    }
    
    func hideButtons(){
        rockButton.isHidden = true
        paperButton.isHidden = true
        scissorsButton.isHidden = true
        chooseItemLabel.isHidden = true
    }
    
    func showButtons(){
        rockButton.isHidden = false
        paperButton.isHidden = false
        scissorsButton.isHidden = false
        chooseItemLabel.isHidden = false
    }
    
    @IBAction func itemButtonPressed(_ sender: UIButton) {
        switch sender.tag {
        case 0:
            choosedItem = .rock
            display()
            print("rock")
        case 1:
            choosedItem = .paper
            display()
            print("paper")
        case 2:
            choosedItem = .scissors
            display()
            print("scissors")
        default:
            break
        }
        
        RPSImageFirst.image = images[sender.tag]
        
        playButton.isEnabled = true
    }
    
    @IBAction func playButton(_ sender: Any) {
        switch mode{
        case .automatic:
            throwButton()
        case .manual:
            throwManual()
        }
    }
    
    func randomIndex() -> Int {
        return Int.random(in: 0..<images.count)
    }
    
    func throwButton() {
        playerAIndex = randomIndex()
        playerBIndex = randomIndex()
        
        evaluateResult()
        
        display()
    }
    
    func throwManual(){
        
        guard let item = choosedItem else{
            print("No item selected")
            return
        }
        
        switch item{
        case .rock:
            playerAIndex = 0
        case .paper:
            playerAIndex = 1
        case .scissors:
            playerAIndex = 2
        }
        playerBIndex = randomIndex()
        
        evaluateResult()
        displayDefault()
    }
    
    func evaluateResult(){
        if((playerAIndex + 1) % 3 == playerBIndex % 3){
            losses += 1
            isWin = false
        }
        else{
            if(playerAIndex == playerBIndex){
                ties += 1
                isWin = false
            }
            else{
                wins += 1
                isWin = true
            }
        }
    }
    
    func displayDefault(){
        switch choosedItem{
        case .rock:
            RPSImageFirst.image = images[0]
        case .paper:
            RPSImageFirst.image = images[1]
        case .scissors:
            RPSImageFirst.image = images[2]
        default:
            break
        }
        RPSImageSecond.image = images[randomIndex()]
        
        winsLabel.text = "Wins: \(wins)"
        lossesLabel.text = "Losses: \(losses)"
        tiesLabel.text = "Ties: \(ties)"
        
        if(isWin){
            if(playerAIndex == playerBIndex){
                isWinLabel.text = "Tie"
            }
            else{
                isWinLabel.text = "Win"
            }
        }
        else{
            if(playerAIndex == playerBIndex){
                isWinLabel.text = "Tie"
            }
            else{
                isWinLabel.text = "Lose"
            }
        }
    }
    
    func display() {
        RPSImageFirst.image = images[playerAIndex]
        RPSImageSecond.image = images[playerBIndex]
        
        winsLabel.text = "Wins: \(wins)"
        lossesLabel.text = "Losses: \(losses)"
        tiesLabel.text = "Ties: \(ties)"
        
        if(isWin){
            if(playerAIndex == playerBIndex){
                isWinLabel.text = "Tie"
            }
            else{
                isWinLabel.text = "Win"
            }
        }
        else{
            if(playerAIndex == playerBIndex){
                isWinLabel.text = "Tie"
            }
            else{
                isWinLabel.text = "Lose"
            }
        }
    }
}
