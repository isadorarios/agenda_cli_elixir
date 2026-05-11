defmodule AgendaCli.MixProject do
  use Mix.Project

  def project do
    [
      app: :agenda_cli,
      version: "0.1.0",
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      escript: [main_module: AgendaCli], 
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp deps do
    [
      # Adicione a biblioteca Jason aqui:
      {:jason, "~> 1.4"}
    ]
  end
end