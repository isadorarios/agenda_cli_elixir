defmodule AgendaCli.Contacts do
  @derive Jason.Encoder
  defstruct [:id, :name, :company, :phone, :email]

  def add(contatos, params) do
    novo = struct(__MODULE__, Map.put(params, :id, System.system_time(:millisecond)))
    [novo | contatos]
  end

  def delete(contatos, id) do
    Enum.reject(contatos, fn c -> c.id == id end)
  end

  def edit(contatos, id, novos_dados) do
    Enum.map(contatos, fn c ->
      if c.id == id, do: Map.merge(c, Map.new(novos_dados)), else: c
    end)
  end

  def search(contatos, {campo, valor}) do
    valor_down = String.downcase(valor)
    Enum.filter(contatos, fn c ->
      alvo = Map.get(c, campo) |> to_string() |> String.downcase()
      String.contains?(alvo, valor_down)
    end)
  end
end