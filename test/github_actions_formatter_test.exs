defmodule GithubActionsFormatterTest do
  use ExUnit.Case, async: true

  alias ExUnit.AssertionError

  defp test_struct(state, opts \\ []) do
    %ExUnit.Test{
      module: opts[:module] || SomeTest,
      name: opts[:name] || :it_works,
      state: state,
      tags: %{
        file: opts[:file] || Path.join(File.cwd!(), "test/some_test.exs"),
        line: opts[:line] || 42
      }
    }
  end

  describe "annotation/1" do
    test "failed test produces an ::error line with relative file and line" do
      failure = {:error, %AssertionError{message: "expected true"}, []}
      test = test_struct({:failed, [failure]}, name: :boom, module: My.Mod)

      assert GithubActionsFormatter.annotation(test) =~
               "::error file=test/some_test.exs,line=42,title=My.Mod boom::"
    end

    test "newlines escape as %0A so the annotation stays on one line" do
      failure = {:error, %AssertionError{message: "line one\nline two"}, []}
      test = test_struct({:failed, [failure]})

      line = GithubActionsFormatter.annotation(test)

      refute line =~ "\n"
      assert line =~ "line one%0A"
      assert line =~ "line two"
    end

    test "invalid kind also produces an annotation" do
      failure = {:error, %AssertionError{message: "setup blew up"}, []}
      test = test_struct({:invalid, [failure]})

      assert GithubActionsFormatter.annotation(test) =~ "::error file="
    end

    test "missing :file tag returns nil" do
      failure = {:error, %AssertionError{message: "x"}, []}

      test = %ExUnit.Test{
        module: M,
        name: :t,
        state: {:failed, [failure]},
        tags: %{line: 1}
      }

      assert GithubActionsFormatter.annotation(test) == nil
    end
  end
end
