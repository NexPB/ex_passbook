defmodule Passbook.LowerLevel.Action do
  @moduledoc """
  A Featured Action: a button that Wallet shows below the pass.

  Available in iOS 27.0.
  """

  @derive Jason.Encoder
  defstruct [:identifier, :type, :url]

  @type t() :: %__MODULE__{
          identifier: String.t(),
          type: String.t(),
          url: String.t() | nil
        }
end
