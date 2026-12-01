-- rainbow_csv: highlights every column of CSV/TSV files in a different
-- color and offers :RainbowAlign, :RainbowQuery (SQL-like queries), ...
-- Loaded at startup on purpose: it detects the separator of a file itself
-- (see the table below) when the buffer is read.
--
-- |Filetype       | Separator     | Extension | Properties                                          |
-- |---------------|---------------|-----------|-----------------------------------------------------|
-- |csv            | , (comma)     | .csv      | Ignored inside double-quoted fields                 |
-- |tsv            | \t (TAB)      | .tsv .tab |                                                     |
-- |csv_semicolon  | ; (semicolon) |           | Ignored inside double-quoted fields                 |
-- |csv_whitespace | whitespace    |           | Consecutive whitespaces are merged                  |
-- |csv_pipe       | |      (pipe) |           |                                                     |
-- |rfc_csv        | , (comma)     |           | Same as "csv" but allows multiline fields           |
-- |rfc_semicolon  | ; (semicolon) |           | Same as "csv_semicolon" but allows multiline fields |
return {
    "mechatroner/rainbow_csv",
}
