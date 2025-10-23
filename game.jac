import random;

obj Game {
    has won: bool = False;

    def play {
        raise NotImplementedError("Subclasses must implement this method.");
    }
}

obj RockPaperScissorsGame (Game) {
    has choices: list[str] = ["rock", "paper", "scissors"];
    has user_score: int = 0, computer_score: int = 0;

    def play {
        round = 1;
        while round <= 3 {
            print(f"\n--- Round {round} ---");
            user_choice = input("Choose rock, paper, or scissors: ").lower();
            if user_choice not in self.choices {
                print("Invalid choice. Try again.");
                continue;
            };

            computer_choice = random.choice(self.choices);
            print(f"Computer chose {computer_choice}");

            self.check_winner(user_choice, computer_choice);
            round += 1;
        };

        self.show_final_result();
    }

    def check_winner(user: str, computer: str) {
        if user == computer {
            print("It's a tie!");
        } elif (user == "rock" and computer == "scissors") or
              (user == "paper" and computer == "rock") or
              (user == "scissors" and computer == "paper") {
            print("You win this round!");
            self.user_score += 1;
        } else {
            print("Computer wins this round!");
            self.computer_score += 1;
        };
        print(f"Score — You: {self.user_score}, Computer: {self.computer_score}");
    }

    def show_final_result {
        print("\n=== Final Results ===");
        print(f"You: {self.user_score} | Computer: {self.computer_score}");
        if self.user_score > self.computer_score {
            print("🏆 You are the overall winner!");
        } elif self.user_score < self.computer_score {
            print("💻 Computer wins the game!");
        } else {
            print("🤝 It's a draw!");
        };
    }
}

with entry {
    game = RockPaperScissorsGame();
    game.play();
    again = input("\nDo you want to play again? (yes/no): ").lower();
    if again == "yes" {
        game = RockPaperScissorsGame();
        game.play();
    };
}