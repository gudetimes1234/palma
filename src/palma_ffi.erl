-module(palma_ffi).
-export([enable_raw_mode/0, read_key/0]).

enable_raw_mode() ->
  shell:start_interactive({noshell, raw}),
  nil.

read_key() ->
  case io:get_chars("", 1) of
    eof -> {error, nil};
    {error, _} -> {error, nil};
    Chars -> {ok, unicode:characters_to_binary(Chars)}
  end.
