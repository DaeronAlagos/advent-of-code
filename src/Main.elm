module Main exposing (..)

import Browser
import Html exposing (Html, button, div, img, label, span, text, textarea)
import Html.Attributes exposing (class, name, placeholder, rows, src)
import Html.Events exposing (onClick, onInput)


main =
    Browser.element { init = init, update = update, view = view, subscriptions = subscriptions }


type alias Model =
    { input : String
    }


init : () -> ( Model, Cmd msg )
init _ =
    ( { input = "" }
    , Cmd.none
    )


type Msg
    = InputChanged String


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        InputChanged input ->
            ( { model | input = input }, Cmd.none )


view : Model -> Html Msg
view model =
    div [ class "flex flex-col h-screen items-center justify-center gap-4" ]
        [ img [ src "/static/elm-elf.webp", class "h-60" ] []
        , div [ class "w-96" ]
            [ div [ class "relative w-full min-w-[200px]" ]
                [ textarea
                    [ onInput InputChanged
                    , rows 8
                    , class "w-full aria-disabled:cursor-not-allowed outline-none focus:outline-none text-stone-800 dark:text-white placeholder:text-stone-600/60 ring-transparent border border-stone-200 transition-all ease-in disabled:opacity-50 disabled:pointer-events-none select-none text-sm py-2 px-2.5 ring shadow-sm bg-white rounded-lg duration-100 hover:border-stone-300 hover:ring-none focus:border-stone-400 focus:ring-none peer"
                    , name "puzzleInput"
                    , placeholder "Puzzle Input"
                    ]
                    []
                ]
            ]
        ]


subscriptions : Model -> Sub msg
subscriptions model =
    Sub.none
