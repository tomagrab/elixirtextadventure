defmodule Choices.MainMenu.MainMenuChoices do
  def choices do
    choices = [
      %Structs.Choice{
        numeric_value: 1,
        display_text: "Start Game",
        action: fn ->
          State.GameState.set_status(:in_game)
          Game.start()
        end
      },
      %Structs.Choice{
        numeric_value: 2,
        display_text: "Credits",
        action: fn ->
          Credits.Credits.display_credits()
        end
      },
      %Structs.Choice{
        numeric_value: 3,
        display_text: "Exit",
        action: fn ->
          IO.puts("Exiting game. Goodbye!")
          System.stop(0)
        end
      }
    ]

    choices
  end
end
