defmodule AgendaCli do
  alias AgendaCli.{Contacts, Store}

  def main(_args \\ []) do
    IO.puts("=== AGENDA CLI ELIXIR ===")
    loop(Store.load())
  end

  defp loop(contatos) do
    input = IO.gets("\nagenda> ") |> String.trim()
    
    case parse_input(input) do
      {:add, params} ->
        novos = Contacts.add(contatos, params)
        Store.save(novos)
        IO.puts("Contato adicionado.")
        loop(novos)

      {:list} ->
        exibir_lista(contatos)
        loop(contatos)

      {:del, id} ->
        novos = Contacts.delete(contatos, id)
        Store.save(novos)
        IO.puts("Contato removido.")
        loop(novos)

      {:edit, id, params} ->
        novos = Contacts.edit(contatos, id, params)
        Store.save(novos)
        IO.puts("Contato atualizado.")
        loop(novos)

      {:search, flag} when not is_nil(flag) ->
        contatos |> Contacts.search(flag) |> exibir_lista()
        loop(contatos)

      {:search, nil} ->
        IO.puts("Erro: O comando search precisa de uma flag (ex: --name Ana)")
        loop(contatos)

      {:show, id} ->
        contato = Enum.find(contatos, fn c -> c.id == id end)
        exibir_contato(contato)
        loop(contatos)

      :exit -> 
        IO.puts("Saindo...")

      :error -> 
        IO.puts("Comando ou flags inválidos. Verifique o ID e os parâmetros.")
        loop(contatos)
    end
  end

  # --- Helpers de Parsing ---
  defp parse_input(input) do
    parts = String.split(input, " ", parts: 2)
    case parts do
      ["exit"] -> :exit
      ["list"] -> {:list}
      ["add", resto] -> {:add, Map.new(parse_flags(resto))}
      ["del", id_str] -> parse_id_action(:del, id_str)
      ["show", id_str] -> parse_id_action(:show, id_str)
      ["search", resto] -> {:search, List.first(parse_flags(resto))}
      ["edit", resto] ->
        case String.split(resto, " ", parts: 2) do
          [id_str, flags_str] -> 
            case Integer.parse(id_str) do
              {id, _} -> {:edit, id, parse_flags(flags_str)}
              :error -> :error
            end
          _ -> :error
        end
      _ -> :error
    end
  end

  defp parse_id_action(action, id_str) do
    case Integer.parse(id_str) do
      {id, _} -> {action, id}
      :error -> :error
    end
  end

  # NOVA VERSÃO DO PARSE_FLAGS: Limpa aspas e lida melhor com espaços
  defp parse_flags(str) do
    # O OptionParser.split entende aspas, permitindo --name "Ana Lima"
    args = OptionParser.split(str)
    
    {parsed, _, _} = OptionParser.parse(args, 
      switches: [name: :string, company: :string, phone: :string, email: :string])
    
    # Remove aspas residuais que o terminal possa ter enviado
    Enum.map(parsed, fn {k, v} -> {k, String.replace(v, ~r/[\"\']/, "")} end)
  end

  defp exibir_lista(lista) do
    if Enum.empty?(lista) do
      IO.puts("\nNenhum contato encontrado.")
    else
      IO.puts("\nID | NOME | TELEFONE")
      Enum.each(lista, fn c -> 
        # Interpolação garante que a exibição ignore aspas de controle
        IO.puts("#{c.id} | #{c.name} | #{c.phone}") 
      end)
    end
  end

  defp exibir_contato(nil), do: IO.puts("Contato não encontrado.")
  defp exibir_contato(c) do
    IO.puts("\nDetalhes do Contato:")
    IO.puts("ID: #{c.id}")
    IO.puts("Nome: #{c.name}")
    IO.puts("Empresa: #{c.company}")
    IO.puts("Fone: #{c.phone}")
    IO.puts("Email: #{c.email}")
  end
end