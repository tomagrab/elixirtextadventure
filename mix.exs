defmodule ElixirTextAdventure.MixProject do
  use Mix.Project

  def project do
    [
      app: :elixirtextadventure,
      version: "0.1.0",
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: aliases(),

      # Docs
      name: "Elixir Text Adventure",
      # TODO: Update this
      source_url: "https://github.com/USER/PROJECT",
      docs: &docs/0
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      mod: {ElixirTextAdventure, []},
      extra_applications: [:logger]
    ]
  end

  defp aliases do
    [
      play: "run --no-halt"
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:ex_doc, "~> 0.34", only: :dev, runtime: false, warn_if_outdated: true}
    ]
  end

  defp docs do
    [
      main: "Elixir Text Adventure",
      # TODO: Update this
      extras: ["README.md"]
    ]
  end
end
