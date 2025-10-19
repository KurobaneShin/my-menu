if Code.ensure_loaded?(Credo.Check) do
  defmodule Credo.Checks.Ash.ActionsOrder do
    @moduledoc """
    Checks that Ash action definitions are ordered based on their action type.
    """

    use Credo.Check,
      base_priority: :normal,
      category: :consistency,
      param_defaults: [
        order: [:read, :create, :update, :destroy, :action]
      ],
      explanations: [
        check: "",
        params: [
          order: "Order for action types"
        ]
      ]

    @impl true
    def run(%SourceFile{} = source_file, params) do
      run_meta = IssueMeta.for(source_file, params)
      order = Params.get(params, :order, __MODULE__)

      Credo.Code.prewalk(source_file, fn
        {:actions, _, [[do: {:__block__, _, actions}]]} = ast, issues when is_list(actions) ->
          {_, issues} =
            Enum.reduce(actions, {0, issues}, fn
              {type, ast_meta, [name | _]}, {prev_index, issues}
              when is_atom(type) and is_atom(name) ->
                index = Enum.find_index(order, &(&1 == type)) || prev_index

                if index < prev_index do
                  prev_type = Enum.at(order, prev_index)
                  issue = issue_for(run_meta, ast_meta, type, name, prev_type)

                  {index, issues ++ [issue]}
                else
                  {index, issues}
                end

              _, {index, issues} ->
                {index, issues}
            end)

          {ast, issues}

        ast, issues ->
          {ast, issues}
      end)
    end

    defp issue_for(run_meta, ast_meta, type, name, prev_type) do
      format_issue(
        run_meta,
        message:
          "#{String.capitalize("#{type}")} `:#{name}` should be defined before #{prev_type} actions.",
        line_no: ast_meta[:line],
        trigger: "#{type} :#{name}"
      )
    end
  end
end
