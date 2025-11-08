defmodule TempConverter do
  @moduledoc """
  Documentation for `TempConverter`.
  """
  def convert_temp(temp, from_unit, to_unit) when is_number(temp) do
    cond do
      {from_unit, to_unit} == {:celsius, :fahrenheit} -> celsius_to_fahrenheit(temp)
      {from_unit, to_unit} == {:fahrenheit, :celsius} -> fahrenheit_to_celsius(temp)
      true -> {:error, "Unsupported conversion"}
    end
  end

  defp celsius_to_fahrenheit(temp) do
    if temp < -273.15, do: {:error, "Temperature below absolute zero!"}, else: {:ok, (temp * 9 / 5) + 32}
  end

  defp fahrenheit_to_celsius(temp) do
    # if temp < -459.67, do: {:error, "Temperature below absolute zero!"}, else: {:ok, (temp - 32) * 5 / 9}
    case temp do
      _ when temp < -459.67 -> {:error, "Temperature below absolute zero!"}
      _ -> {:ok, (temp - 32) * 5 / 9}
    end
  end

end
