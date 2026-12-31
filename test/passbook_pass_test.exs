defmodule PassbookPassTest do
  use ExUnit.Case
  doctest Passbook.Pass

  test "encodes the iOS 27 keys" do
    json =
      %Passbook.Pass{
        poster_generic: %Passbook.PassStructure{
          primary_fields: [%Passbook.LowerLevel.Field{key: "name", value: "Ada"}]
        },
        featured_actions: [
          %Passbook.LowerLevel.Action{identifier: "a", type: "shop", url: "https://shop.test"}
        ]
      }
      |> Passbook.Pass.generate_json()
      |> Jason.decode!()

    assert json["posterGeneric"] == %{"primaryFields" => [%{"key" => "name", "value" => "Ada"}]}

    assert json["featuredActions"] == [
             %{"identifier" => "a", "type" => "shop", "url" => "https://shop.test"}
           ]
  end
end
