module Main exposing (..)

import Browser
import Html exposing (Html, button, div, span, text)
import Html.Attributes exposing (class, classList)
import Html.Events exposing (onClick)


main =
    Browser.element { init = init, update = update, view = view, subscriptions = subscriptions }


type alias Model =
    { count : Int }


init : () -> ( Model, Cmd msg )
init _ =
    ( { count = 0 }
    , Cmd.none
    )


type Msg
    = Increment
    | Decrement


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        Increment ->
            ( { model | count = model.count + 1 }, Cmd.none )

        Decrement ->
            ( { model | count = model.count - 1 }, Cmd.none )


view : Model -> Html Msg
view model =
    div [ class "flex flex-col h-screen items-center justify-center" ]
        [ button [ onClick Decrement, class "w-24 bg-gray-100 border p-2" ] [ text "-" ]
        , div [ class "text-center my-4" ] [ text (String.fromInt model.count) ]
        , button [ onClick Increment, class "w-24 bg-gray-100 border p-2" ] [ text "+" ]
        ]


subscriptions : Model -> Sub msg
subscriptions model =
    Sub.none
