defmodule GithubActionsFormatter.MixProject do
  use Mix.Project

  @version "0.1.0"
  @source_url "https://github.com/jtsmills/github_actions_formatter"

  def project do
    [
      app: :github_actions_formatter,
      version: @version,
      elixir: "~> 1.15",
      deps: deps(),
      package: package(),
      docs: docs(),
      description: "ExUnit formatter that emits GitHub Actions annotations for failing tests.",
      name: "GithubActionsFormatter",
      source_url: @source_url
    ]
  end

  def application, do: [extra_applications: [:logger, :ex_unit]]

  defp deps, do: [{:ex_doc, "~> 0.34", only: :dev, runtime: false}]

  defp package do
    [
      licenses: ["MIT"],
      maintainers: ["Justin Mills <me@jtsmills.com>"],
      links: %{
        "GitHub" => @source_url,
        "Changelog" => "#{@source_url}/blob/main/CHANGELOG.md"
      },
      files: ~w(lib mix.exs README.md LICENSE CHANGELOG.md .formatter.exs)
    ]
  end

  defp docs do
    [
      main: "readme",
      source_url: @source_url,
      source_ref: "v#{@version}",
      extras: ["README.md", "CHANGELOG.md"]
    ]
  end
end
