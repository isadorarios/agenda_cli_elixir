defmodule AgendaCli.Store do
  @file_path "contacts.json"

  def save(contatos) do
    json = Jason.encode!(contatos, pretty: true)
    File.write!(@file_path, json)
  end

  def load do
    if File.exists?(@file_path) do
      @file_path
      |> File.read!()
      |> Jason.decode!(keys: :atoms)
      |> Enum.map(fn mapa -> struct(AgendaCli.Contacts, mapa) end)
    else
      []
    end
  end
end