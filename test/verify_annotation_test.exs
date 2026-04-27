defmodule VerifyAnnotationTest do
  use ExUnit.Case, async: true

  test "intentional failure to verify GitHub Actions annotation rendering" do
    assert 1 == 2
  end
end
